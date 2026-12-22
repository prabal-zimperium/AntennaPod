PATCHING=true
VERBOSE=true
BUILD=true
ZSHIELD=true
BETA=false
PCLOUDY_QA=true

OFFLINE=false
SECURE=true
CHINA_STORE=false
QUICK_MALWARE=false
LOCK_OTA=false
NO_THREAT_REPORTING=false
ZDEFEND_ZSHIELD_VERSION="3_31"
#ZSHIELD_PATH="/Applications/zShield.app"
#ZSHIELD_PATH="/Applications/zShield_3_32.app"
#ZSHIELD_PATH="/Applications/zShield_3_27_1.app"
#ZSHIELD_PATH="/Applications/zShield_3_30.app"
ZSHIELD_PATH="/Applications/zShield_3_33_1.app"
# only enabled Signature Verification for running in pcloudy
ZSHIELD_SV=false

CONFIG_JARS=(
	"/Users/mohammedtausif.warsi/Projects/zDefend/5_11_103_21Dec2026/config_sdk_5.11.103.jar"
	#"/Users/mohammedtausif.warsi/Projects/zDefend/5_11_101_25Nov2026/config_sdk_5.11.101.jar"
	#"/Users/mohammedtausif.warsi/Projects/zDefend/5_10_85_7Sep2026/config_sdk_5.10.85.jar"
	#"/Users/mohammedtausif.warsi/Projects/zDefend/5_10_43_EA14June2026/config_sdk_5.10.43.jar"
	#"/Users/mohammedtausif.warsi/Projects/zDefend/5_10_41_EA14June2026/config_sdk_5.10.41.jar"
    #"/Users/mohammedtausif.warsi/Projects/zDefend/5_10_29_EA27May2026/config_sdk_5.10.29.jar"
    #"/Users/mohammedtausif.warsi/Projects/zDefend/5_10_9_EA_18Apr2026/config_sdk_5.10.9.jar"
    #"/Users/mohammedtausif.warsi/Projects/zDefend/5_8_51_EA_29Sep2025/config_sdk_5.8.51.jar"
    #"/Users/mohammedtausif.warsi/Projects/zDefend/5_7_73_EA_27June2025/config_sdk_5.7.73.jar"
    #"/Users/mohammedtausif.warsi/Projects/zDefend/5_6_38_EA_17Apr2025_patch/config_sdk_5.6.38.jar"    
)
CURRENT_DIR=$(pwd)
for PATCH_JAR in "${CONFIG_JARS[@]}"
do
	echo "=========================================================="
    echo "Processing: $(basename "$PATCH_JAR")"	
	ANTENNAPOD_DIR="/Users/mohammedtausif.warsi/Projects/zDefend/AntennaPod/AntennaPodGitZDefend/AntennaPod"
	# Use dirname to get the parent path
	ZDEFEND_PARENT_DIR=$(dirname "$PATCH_JAR")
	PARENT_FOLDER_NAME=$(basename "$ZDEFEND_PARENT_DIR")
	SDK_VERSION=$(echo "$PARENT_FOLDER_NAME" | cut -d'_' -f1,2,3)
	
	echo "Parent Directory: $ZDEFEND_PARENT_DIR"
	echo "SDK Version: $SDK_VERSION"
	
	ORIGINAL_SDK_FILE_STARTSWITH="ZDefend-protected-consumer-release-sdk-"
	ORIGINAL_VERBOSE_SDK_FILE_STARTSWITH="ZDefend-verbose-protected-consumer-release-sdk-"
	OUTPUT_SDK="zdefend_antennapod.aar"
	cd ${ZDEFEND_PARENT_DIR}
	cd native/Android
	if $PATCHING; then
		#CONFIG_JAR="/Users/mohammedtausif.warsi/Projects/zDefend/5_10_4_EA_9Apr2026/config_sdk_5.10.4.jar"
		#mtdqa COMPATIBILITY 5963
		
		if $PCLOUDY_QA; then
			# PCLOUDY_QA
			ANDROID_ACTIVATION_LINK="U2FsdGVkX18hz1Ok2ghYd1dItvnAPYWmaA2XPbylbAl6PmZY_9RKrOToZt0rxCzbW51ZzsiBVjIeGhmAFJBH8huRYGTqCIKPumxB9nZxlrazDlcgIxPjocPNI9qQAH0Xvt5anOjpGyPJVZcH6rwY8nXHS6dhJS1x1O-QB-wKIWzrqsC7y_r8ujL9Ku8ZiRaOhgxGdOsgzFKtKC3SpAM0cPRx-ezOfzdHvJsQp-oohwQ09yCBEc_QKkaux8MPDBfLklWdbq0NWSFYux4g_DVAmGItKRsXcSJ5hN37qCJPNQ7PKISW8DLENzjQABDgbSv_pZxAvZXmg941JRaQ0tlDi2ssAFcjKjEWqwJI9LzmIvhdhvJsWAZQhMePYu1lQ0P4JpboQ7GSArCYkVz1LaDREWrnPcRt6G2bMTgrvceaVscPWpL7eShbFqZjd5nZuIzlJQqit_hR12jrpL11mji6Szi4oJzyDy_kBkknZ4OsoaMtnSUkmdQSv5hbH_4D_mWS"
		else
			# SAUCELABS_QA
			ANDROID_ACTIVATION_LINK="U2FsdGVkX1-L8zRmnmIm5ZRAcPkeyl51Mk-mnTICAXJG--dhChgyvD7LiQEITBqC-PC0Eqp2oJeSoMWGz2OWn7n6d0zV4A4CcVv1c2NASVQYUEMwIJTThi-Z849-OKgBSh1En9XFJinQCd_4cxwE16X1ysdEAePLF46wYsYqVVXw4OMk3HNiWRfx8vi7xN6k9mmdpKralq8EISE9sFDJRp_90vLaOLhJkbJTb2JxS6vfNL8hX81mBNwKFA8wl9khQ4tO-BseI6MzdPkcn_mTOCVS5nJz_dnBDz4nEUfw-DOe_SPlGicccDYlW0j3G7eQ4dtEnocNzNkc8RLfBvTn9iQlrRwSZlrYavWsPNKeTo4Yx035bwti4XYtAsLOjO7QmmcAYFI-pQ96JWukikrsfzvzIWVA3G_xVVmVUGQ02F7VbUGPwEN8xS1IL_ZQbouf3rXiXvGxMS36XqO0xzfVFcLzSyyKipIagnHIm60Pntm34gWBi-s8uh4DZHq8o1WR"
		fi	
		if $VERBOSE; then
			ORIGINAL_SDK_FILE=$(find . -maxdepth 1 -type f -name "${ORIGINAL_VERBOSE_SDK_FILE_STARTSWITH}*.aar" | head -n 1)
			if [ -z "$ORIGINAL_SDK_FILE" ]; then
        		echo "Verbose SDK not found, falling back to standard SDK..."
        		ORIGINAL_SDK_FILE=$(find . -maxdepth 1 -type f -name "${ORIGINAL_SDK_FILE_STARTSWITH}*.aar" | head -n 1)
    		fi
		else 
			ORIGINAL_SDK_FILE=$(find . -maxdepth 1 -type f -name "${ORIGINAL_SDK_FILE_STARTSWITH}*.aar" | head -n 1)
		fi
		
		JAVA_CMD="ZDX_CONFIG_SDK=entitled java -jar ${PATCH_JAR}" 
		if $OFFLINE; then
			JAVA_CMD+=" --offline"
		fi
		if $BETA; then
			JAVA_CMD+=" --beta"
		fi
		if $SECURE; then
			JAVA_CMD+=" --secure"	
		fi
		if $CHINA_STORE; then
			JAVA_CMD+=" --china-store"
		fi
		if $QUICK_MALWARE; then
			JAVA_CMD+=" --quick-malware"
		fi
		if $LOCK_OTA; then
			JAVA_CMD+=" --lock-ota"
		fi
		if $NO_THREAT_REPORTING; then
			JAVA_CMD+=" --no-threatreporting"
		fi
		JAVA_CMD+=" -k ${ANDROID_ACTIVATION_LINK}"
		JAVA_CMD+=" -b de.danoeh.antennapod.debug"
		JAVA_CMD+=" -s ${ORIGINAL_SDK_FILE}"
		JAVA_CMD+=" -o ${OUTPUT_SDK}"
		JAVA_CMD+=" -v"

		echo "${GREEN} Executing: ${JAVA_CMD} ${NC}"
		eval $JAVA_CMD
		# Capture the exit status
		status=$?
		if [ $status -eq 0 ]; then
    		echo "Java command succeeded!"
		else
    		echo "Java command failed with exit code: $status"
    		exit 1
		fi
	fi
	if $BUILD; then
		cp ./zdefend_antennapod.aar $ANTENNAPOD_DIR/app/libs/zdefend.aar
		cd $ANTENNAPOD_DIR
		./gradlew clean assembleFreeRelease && echo "APK created in folder $(pwd)/app/build/outputs/apk/free/release/"
	fi	
	#java -jar /Users/mohammedtausif.warsi/Projects/zDefend/5_9_36_EA_10Feb2026/config_sdk_5.9.36.jar --offline -k U2FsdGVkX19zmwCVPs8VfofS23fOkzvp_zBHxet5PB6hzAeNaXhwHmWZFqNjnG4chEooSSbs-6GoDgxXyPSGAHfwvAdgaSH6oq8VdTRF45IZy7FWvKgJ6yJv9Ah_jL8-5w143y3lPmO-PzFFAFNlYYa7YskmXgiZ9k86VceGDIp-9GzLeHH2L2OEtSKsSuz5QUyUebsVNwU2dGcOZ8cxB-RHn027ttUjgbdHApoOlVEPf5LPEEIPhjvrVa7rzCdBd5iYcquKQW3ssbU30zBXjt-5PmubYewkVezjc4q8QlVa-Z9KxvApH0-6syc6z6YRGNu-wUZNJR47IoI6Vc800UCazEhiHpQIpaOySMmm3BsMglD5kkXLRCUbSHV-KmpPGGG8BYfQBtBa6q8ii2rS6V4t8PmBqtvajt1MSP5VLH4FkbuOEP94RnbUyivDQYQ2VVnW2jkv0kKb1Hh8EPklq77C8Z2awt6FBDU4NkOam0llka4YXRzTDQSJD4qSGoK9 -b de.danoeh.antennapod.debug -s ./ZDefend-protected-consumer-release-sdk-5-9-36-2026-02-07-20-04-23.aar -o zdefend_antennapod.aar -v
	# BundleId : de.danoeh.antennapod.debug, AppActivity : de.danoeh.antennapod.activity.SplashActivity
	if $ZSHIELD; then
		XML_FILE="/Users/mohammedtausif.warsi/Projects/zDefend/AntennaPod/AntennaPodGitZDefend/AntennaPod/zShield/AntennaPodAndroid_Standard_new.nwproj"
		
		echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --upgrade ${XML_FILE} ${NC}"	
		${ZSHIELD_PATH}/Contents/MacOS/scp-tool --upgrade $XML_FILE
		echo "${GREEN} Start Prepare  ${NC}"
		echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --prepare ${XML_FILE} ${NC}"
		${ZSHIELD_PATH}/Contents/MacOS/scp-tool --prepare $XML_FILE
		echo "${GREEN} Prepare done , Starting with Analyze ${NC}"
		echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --analyze ${XML_FILE} ${NC}"
		${ZSHIELD_PATH}/Contents/MacOS/scp-tool --analyze $XML_FILE
		echo "${GREEN} Analyze done , Starting with Protect ${NC}"
		echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --protect ${XML_FILE} ${NC}"
		${ZSHIELD_PATH}/Contents/MacOS/scp-tool --protect $XML_FILE
		echo "${GREEN} Protect done , will copy the protected file${NC}"
		RULE_ENV="PROD"
		if $BETA; then
			RULE_ENV="BETA"
		fi
		FORCED_OFFLINE=""
		if $OFFLINE; then
			FORCED_OFFLINE="_of"
		fi
		QUICKMALWARE=""
		if $QUICK_MALWARE; then
			QUICKMALWARE="_qm"
		fi
		SECURED=""
		if $SECURE; then
			SECURED="_sc"
		fi
		LOCKED_OTA=""
		if $LOCK_OTA; then
			LOCKED_OTA="_lO"
		fi
		NO_THREAT_REP=""
		if $NO_THREAT_REPORTING; then
			NO_THREAT_REP="_tr"
		fi
		ZSHIELD_SIGN_VERIFY=""
		if $ZSHIELD_SV; then
			ZSHIELD_SIGN_VERIFY="_SV"
		fi
		ZSHIELD_VERSION=$(${ZSHIELD_PATH}/Contents/MacOS/scp-tool --version 2>&1 | grep -m 1 -oE '[0-9]+\.[0-9]+\.[0-9]+' | tr '.' '_')
		echo "Extracted version: $ZSHIELD_VERSION"
		if $PCLOUDY_QA; then
			pwd
			echo "cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/release/app-free-release-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_P_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk"
			cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/release/app-free-release-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_P_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk
		else
			echo "cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/debug/app-free-debug-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_S_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk"
			cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/debug/app-free-debug-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_S_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk
		fi
		echo "Finished without SV processing $SDK_VERSION"
		
		if $ZSHIELD_SV; then
			XML_FILE="/Users/mohammedtausif.warsi/Projects/zDefend/AntennaPod/AntennaPodGitZDefend/AntennaPod/zShield/AntennaPodAndroid_Standard_new_SV.nwproj"
			ABSOLUTE_APK_PATH="${ANTENNAPOD_DIR}/app/build/outputs/apk/free/release/app-free-release.apk"	
			TMP_DIR=$(mktemp -d)
			echo "Exporting signing certificate from keystore... V2 Signature , upgrading minSDK 24 , V1 Signature not supported"
			
			# Export the signing certificate directly from the keystore (DER format)
				#-keystore "/Users/mohammedtausif.warsi/.android/debug.keystore" \
				#-alias androiddebugkey \
				#-storepass android \
			keytool -exportcert \
				-keystore "${ANTENNAPOD_DIR}/zShield/mykeystore.keystore" \
				-alias key0 \
				-storepass password \
				-file "$TMP_DIR/CERT.DER"
			
			if [ ! -f "$TMP_DIR/CERT.DER" ]; then
				echo "Error: Failed to export certificate from keystore."
				rm -r "$TMP_DIR"
				exit 1
			fi
			
			echo "Extracting Base64 Encoded DER-Encoded Public Key from ..."
			
			# Extract the public key from the certificate and convert it to DER format
			openssl x509 -in "$TMP_DIR/CERT.DER" -inform DER -pubkey -noout \
				| openssl pkey -pubin -outform der -out "$TMP_DIR/public.der"
			
			# Base64 encode the DER-encoded public key
			BASE64_KEY=$(base64 < "$TMP_DIR/public.der")
			if [ -z "$BASE64_KEY" ] || [ ${#BASE64_KEY} -lt 10 ]; then
				echo "❌ Error: BASE64_KEY is missing"
				exit 1
			fi
			TAG="publicKey"
			NEW_VALUE="${BASE64_KEY}"
			# Replace tag value without backup
			sed -i "" "s|<$TAG>.*</$TAG>|<$TAG>$NEW_VALUE</$TAG>|" "$XML_FILE"
			echo "✅ Updated <$TAG> to '$NEW_VALUE' in $XML_FILE"
			
			
			echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --upgrade ${XML_FILE} ${NC}"	
			${ZSHIELD_PATH}/Contents/MacOS/scp-tool --upgrade $XML_FILE
			echo "${GREEN} Start Prepare  ${NC}"
			echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --prepare ${XML_FILE} ${NC}"
			${ZSHIELD_PATH}/Contents/MacOS/scp-tool --prepare $XML_FILE
			echo "${GREEN} Prepare done , Starting with Analyze ${NC}"
			echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --analyze ${XML_FILE} ${NC}"
			${ZSHIELD_PATH}/Contents/MacOS/scp-tool --analyze $XML_FILE
			echo "${GREEN} Analyze done , Starting with Protect ${NC}"
			echo "${GREEN} ${ZSHIELD_PATH}/Contents/MacOS/scp-tool --protect ${XML_FILE} ${NC}"
			${ZSHIELD_PATH}/Contents/MacOS/scp-tool --protect $XML_FILE
			echo "${GREEN} Protect done , will copy the protected file${NC}"
			RULE_ENV="PROD"
			if $BETA; then
				RULE_ENV="BETA"
			fi
			FORCED_OFFLINE=""
			if $OFFLINE; then
				FORCED_OFFLINE="_of"
			fi
			QUICKMALWARE=""
			if $QUICK_MALWARE; then
				QUICKMALWARE="_qm"
			fi
			SECURED=""
			if $SECURE; then
				SECURED="_sc"
			fi
			LOCKED_OTA=""
			if $LOCK_OTA; then
				LOCKED_OTA="_lO"
			fi
			NO_THREAT_REP=""
			if $NO_THREAT_REPORTING; then
				NO_THREAT_REP="_tr"
			fi
			ZSHIELD_SIGN_VERIFY=""
			if $ZSHIELD_SV; then
				ZSHIELD_SIGN_VERIFY="_SV"
			fi
			ZSHIELD_VERSION=$(${ZSHIELD_PATH}/Contents/MacOS/scp-tool --version 2>&1 | grep -m 1 -oE '[0-9]+\.[0-9]+\.[0-9]+' | tr '.' '_')
			echo "Extracted version: $ZSHIELD_VERSION"
			if $PCLOUDY_QA; then
				pwd
				echo "cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/release/app-free-release-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_P_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk"
				cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/release/app-free-release-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_P_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk
			else
				echo "cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/debug/app-free-debug-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_S_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk"
				cp $ANTENNAPOD_DIR/app/build/outputs/apk/free/debug/app-free-debug-protected.apk ${CURRENT_DIR}/../antennapod-pr_${SDK_VERSION}_${ZDEFEND_ZSHIELD_VERSION}_${RULE_ENV}${FORCED_OFFLINE}${QUICKMALWARE}${SECURED}${LOCKED_OTA}${NO_THREAT_REP}_S_zS_${ZSHIELD_VERSION}${ZSHIELD_SIGN_VERIFY}.apk
			fi
			echo "Finished with SV processing $SDK_VERSION"
		fi	
	fi
	echo "Finished processing $SDK_VERSION"
done

echo "All tasks completed."