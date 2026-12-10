Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861859;
	b=2ECBq/evZznOWpB/WYaKKBh6VCFoJ9PhRiote7YwXRLLoWN+HblTsy7sTanRjMbSWOY/
	 py2UVV11jj1ZfesrGeo5hNXS6h2TZ2GvrPW9fEXZwlOtxp4W+606Dq7uiJAdYbjMhbRGz
	 JjTLWC0dP8MWleEFXkltsv/Ba0hCHM67kYmQ5MYNx1WX5JLqUh4F78uxeVH/LvwPF4V5y
	 8VIr6xT0cZWVB2/1PsaX4Ipjy8BcCUzhNC7yx5mJoL7EwCEBd62DlWFtGYEy26QlbnqUi
	 2VfkNhxFyqKDoMCx6PhnlZvX+APm20MIzPlPKQGUtRSRw8MPCuUQ8DmQuDy6bW46dTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PvOIyvkM7C/AcH5+wG5HWp2f0ddZEArWrjNpLWA67K8=;
	b=VC1n/D2l0KAqJfMAk7kZY3o7T/4VtutPJIuIRNovq4Pztz8TgmoQv6VQiVfMKPLao2TA
	 vChWNAzLYYd2daByiaS3upUMsAS6Yv/yiYpJ/d50nyQXAneIeErW6oiaRJ3pLmXZgydJ8
	 h746Dcta83sN/4AjqxItMt19vwqnFzkWgoMbyMvdCKYQkfH+LHu+u2Cj2+qGEfZzwRkAp
	 Uh0Wwighw5Jsg2ZAa9KhU1dbnGtm6rhhkisV5p1TDGG1RfETHzSbkqpdRnPFSQsrKv/2V
	 cKqa0paXlPfs3HmfPUnIm8W1kczkwNRd9V3IfPZJQYnVk27j1POhxtuNjrB/G29n8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0utTnSXM;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC95606A697
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC95606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0utTnSXM
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so155597c88.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861858; x=1797466658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PvOIyvkM7C/AcH5+wG5HWp2f0ddZEArWrjNpLWA67K8=;
        b=0utTnSXMGsvYAig62CXh4NPwBh4mGdeYyY3Kd0ZhppiczsfuEZdjrZonnsF/OVDuLy
         fmFVVWedN4LjY5Ps2r2CfD6mHP26S9tZbVgF8PfdKygxkwDNB6mdgTg/ZkXUTXtbX1HR
         R03ezlkBTKM5KUjfKPlJmQRNs2j22YRcajtGkqHXSgRjNAgGT4ozRWJu3a+Ga7YoCSwZ
         maw/ZM25HWxVv8xkkz8CPzGCJ1xA7/JylWTzB100JuCEJ8E00jx99qFDXiKvAMgD3dHK
         i6OTSBIvj0LxV4bSpgRAC/Bl7Rc5OkKOm4z7tIuqgEmEyOTyJNgVKZvqidIq6ReWIKty
         ErkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861858; x=1797466658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PvOIyvkM7C/AcH5+wG5HWp2f0ddZEArWrjNpLWA67K8=;
        b=nfbahpZDXmv2bui2B5CqRoNKGv4ZKxlMcySLMV+9JNSayFvjy882xSmyB2nwvp5luL
         85G03r5+uH2WXdSnQCNCX7erOx3T4MP4u90TkwFthjCR6dsUtHdv5qcvfJcQNsqI+5uh
         9LZE7A44mh91mjrCDXqNl9HEXMyGSYoRbuhXYUmnK75O+EGTPjsZj3qZO1Kcqz5Xki/A
         /ulcksyGhbf1RZvhWMaUOhSbPeEaoJBA7DFE5a1PT3KAMUJtsEDS0cw9qbkCnWSgKeT6
         Rxi6HUv308lsEV2KTCkwtyWfKMy+TCGAYFINWK4mkJuJ94ofLdR/OZLwD5PcW/VWCK+k
         dFZg==
X-Gm-Message-State: AB4q+uEvZgrtE/HGx2wT0blwcYKHxOkEknmuw10jq2yBJ6fw3VYOth9r
	YAcFBjNvrVXB77F78OsBMlP4RpDmPwdPOIC+kvyllp/1XC/kC6/RUJJT
X-Gm-Gg: AZFdTZf9RSF4ZPHK3EBxkIX+GFPTJHy8p80wNzKgovQ1cV4MyVB+rmrmmhRv7G8paIt
	gFVrOSx3SUMTyTTyG5I72iczEHiAZHhwIrdlHrH261mAIiwM7JWvN3Ey72QjM2cpb9r/hvgt3vU
	Vk4V1N+UAOBlVa4BzMUd8RLjbGWGOBU7E1/F1lshW1ROjxKiL8QxVeQNmoc30QFwKcT+9yHtKgr
	w/tArhzWigam5OFe6cPeESc4tOeucMscuGVtTT62YbYHMkPlitdErxvofklMZIS661YF2EhaiAd
	k7BOSpmiUXxwDzR8tsB8oxo18OvD2j9u9mqTeBkZcdo7Raas+CgE6eR+C8aHmMGxsU5LaVnIdXZ
	HceDtV19cd0pFt2biVrriHsjRP9g+1eemaEHuuDzK7TJDEH8WYI6YtKp4AZQV/jT+IlVSo098uQ
	evmgbg9fiJYbmXzXRnYrawqADAwKvbpZ/dWhZDuX+W6TV4UjG4KOvOb6gk+uwRF/prVRUAIFEkf
	W2uDLTTr2v418NrSgy5noiisPyWzhdIQSKA7Z20J1fhq0uux2Lm3SHjNRTsqTCMxAnYYHozckJl
	DgeR09Vufzhl5pLS+TUzipohOmghfYD5RbowNmyaiCSf8jurMChdyse5PEEGGb1JVWnEm715/V5
	SkzGobmKdnnRuOV9Y8Dvb2pEisHilzns=
X-Received: by 2002:a05:7301:4202:b0:389:aaa4:e87d with SMTP id 5a478bee46e88-389bc5d2eb6mr3898378eec.37.1796861857301;
        Wed, 09 Dec 2026 16:17:37 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:37 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 9/9] Docs/ABI: Add ABI documentation for hid-msi
Date: Wed,  9 Dec 2026 16:17:28 -0800
Message-ID: <8dba759c82124f4e872915d0bc9f9a8d202cda7d.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hid-msi has exposed sysfs attributes since 7.3 and none of them are
documented. Add the twelve attributes on the HID device and the six on the
RGB LED device, including the commit attribute this series adds. The
entries record which files depend on firmware support, which ones reach
the MCU on a read, and the errors the driver returns.

Add a Documentation F: line to the MSI HID DRIVER entry so changes to the
file reach linux-input.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 .../ABI/testing/sysfs-driver-hid-msi          | 249 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 250 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
new file mode 100644
index 000000000000..462f73d4503f
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -0,0 +1,249 @@
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the operating mode of the gamepad interface.
+
+		Values are xinput, dinput or desktop. Read returns unsupported
+		when the MCU reports a value the driver has no name for.
+
+		A write also carries the current value of mkeys_function, because
+		the MCU takes both fields in one report.
+
+		Reads and writes return -ENODEV before the device state is read,
+		-EBUSY while the device is suspended, and -EAGAIN while the driver
+		re-reads the MCU state after a reset.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the gamepad_mode attribute.
+
+		Values are xinput, dinput or desktop.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/mkeys_function
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls what the M buttons do.
+
+		Values are macro, disabled or combination. Read returns
+		unsupported when the MCU reports a value the driver has no name
+		for.
+
+		A write also carries the current value of gamepad_mode, because
+		the MCU takes both fields in one report.
+
+		Reads and writes return -ENODEV before the device state is read,
+		-EBUSY while the device is suspended, and -EAGAIN while the driver
+		re-reads the MCU state after a reset.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/mkeys_function_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the mkeys_function attribute.
+
+		Values are macro, disabled or combination.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_mapping_options
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the button_m1 and
+		button_m2 attributes.
+
+		Values are gamepad event names and keyboard key names, separated
+		by spaces.
+
+		This attribute is only present on firmware that supports M button
+		mapping.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m1
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the keyboard keys sent when the M1 button is
+		pressed.
+
+		Writing takes up to five names from button_mapping_options,
+		separated by spaces. Slots the write does not fill are cleared, and
+		writing no names clears the mapping.
+
+		Read returns the names that are set, separated by spaces. A
+		cleared slot is not named.
+
+		This attribute is only present on firmware that supports M button
+		mapping. Returns -ENODEV before the device state is read and -EBUSY
+		while the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m2
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the keyboard keys sent when the M2 button is
+		pressed.
+
+		See button_m1 for the accepted format and the errors returned.
+
+		This attribute is only present on firmware that supports M button
+		mapping.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_left
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls setting the intensity of the left rumble motor.
+
+		Values are 0-100.
+
+		This attribute is only present on firmware that supports rumble.
+		Returns -ENODEV before the device state is read and -EBUSY while
+		the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_right
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls setting the intensity of the right rumble motor.
+
+		Values are 0-100.
+
+		This attribute is only present on firmware that supports rumble.
+		Returns -ENODEV before the device state is read and -EBUSY while
+		the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_range
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the rumble_intensity_left
+		and rumble_intensity_right attributes.
+
+		Values are 0-100.
+
+		This attribute is only present on firmware that supports rumble.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/reset
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	Resets the internal MCU to factory defaults.
+
+		Writing 1 to this path initiates. Writing any other value returns
+		-EINVAL. Settings that have not been committed to flash are lost.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/commit
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	linux-input@vger.kernel.org
+Description:	Copies the working copy of the MCU settings into flash.
+
+		Writing 1 to this path initiates. Writing any other value returns
+		-EINVAL.
+
+		The settings covered are the M button mappings, the rumble
+		intensities, and the RGB effect, color, brightness and speed.
+		Writes to those attributes reach the working copy at once, and
+		only this attribute makes them survive an MCU power loss.
+
+		Every write is a flash write against a limited device lifetime.
+		Write it once when a configuration should survive, and not after
+		every change.
+
+		Returns -EAGAIN while an RGB update has not reached the MCU, and
+		-EBUSY while the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the display effect of the RGB interface.
+
+		Values are monocolor, breathe, chroma, rainbow or frostfire.
+
+		monocolor and breathe display the color written to
+		multi_intensity. chroma, rainbow and frostfire use a fixed color
+		sequence held by the driver, and the value written to brightness
+		applies to every effect.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the effect attribute.
+
+		Values are monocolor, breathe, chroma, rainbow or frostfire.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/enabled
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls enabling or disabling the RGB interface.
+
+		Values are true or false. Disabling writes an all off frame to the
+		MCU.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/enabled_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the enabled attribute.
+
+		Values are true or false.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/speed
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the change rate for the breathe, chroma, rainbow
+		and frostfire effects.
+
+		Values are 0-20, where 20 is the fastest animation. The MCU counts
+		in the opposite direction and the driver inverts the value before
+		writing it.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/speed_range
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the speed attribute.
+
+		Values are 0-20.
+
+		Applies to MSI Claw line of handheld devices.
diff --git a/MAINTAINERS b/MAINTAINERS
index a5b2219bf508..3cab859e822f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19070,6 +19070,7 @@ MSI HID DRIVER
 M:	Derek J. Clark <derekjohn.clark@gmail.com>
 L:	linux-input@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-hid-msi
 F:	drivers/hid/hid-msi.c
 
 MSI EC DRIVER
-- 
2.56.1

