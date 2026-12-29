Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519302;
	b=4m0OOIW35J62ZtLGqWHDljYWfO/XW/q4IvBclYnqs1MKjsJbX46Y0o8j+Rdzz+r6xqd2
	 R2Ts0LJvI6BKzfKJIDKuJLur9nJChnnIJ83KG7LQ1oQwnV3uAZ/KYIc+4za9CBamLr12k
	 otKP3fCMpgZifTY6F/nM/gm7kvAi8vLw4FNb2mCaRP/KSxhPQTxlUI4LQlY7qvPtXwBNo
	 woEhV2XfcsMoJMMQGr4nmEf9C0bwPuAhWad+8i0Pm62SOqfKhwQ/taln7bpHi99Z0s769
	 UAIbm2zyV1FnWhd80mZusi1nDqFrxk3GoHCsjf04ZAb2faFvQpyhWy2PHKWhXmhle0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iqpGZrd8B0BW0EqruHvqpvAkZR5dtum7AvHW2OOCM1I=;
	b=lP9OuwKAsIWAzz6hcplMZaRoZE/M5lcybJBihawiTwSEfmjqF5z9Gbyt8qVk7QjnkpUW
	 eNORRyEefsKmE2+Pe0qiRy3wazv15hHPAeT8CMg5lteCIbTq66B09w5buqQTxs0gbJmEU
	 flW1l5KA4PkVBzAmEtwHlzeuj19XsEof5NYq7ovKR6OzWZ8crO95AX2eGqa8DFUG6OqQw
	 1dRYA4I4HOXpgaiw6QvTPrvW7wixcjXRxBfO26xSmIoEGfPvybrKWQk2m1K9NbmPAr5V5
	 Lv2pt5sc9yfs82t4A2Wr7zhSPqOx9zZhPDCCoahLuEnC5ZWUrJfV74tJhq/t7P4PosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7DtXHKW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D96B606A684
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D96B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7DtXHKW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so11127896eec.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519302; x=1799124102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqpGZrd8B0BW0EqruHvqpvAkZR5dtum7AvHW2OOCM1I=;
        b=t7DtXHKWaXhT1lE92881disdTOci2McSiokvs/v464w4qH/T3DycAMcCoMRSBVeUYP
         u2Woqgg8B3rp6fmZMZHkoNTVKavSD5dxFJ06AkzjwXxkNLnuXW9A6IZOAR+JMVjo10nf
         kW5b5lGP/8FnxdcIjRuV8J3gQ95T025XyZpA9EwvWbt6qtyMhNGyAGd39w0n7TVW/C4m
         g2AMn4lePkgpZqvbt/GyNlqsR2YlpEfDlL/pY5pkuOUxqqm5Dy7CS0O+Qum13TpvJpva
         vabkydKEoDQiLPa7OCigvnvKT4142tNgjRPwKU85DvfAo9HBOGO1I+1Q92hAwQWMzW/X
         1aUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519302; x=1799124102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqpGZrd8B0BW0EqruHvqpvAkZR5dtum7AvHW2OOCM1I=;
        b=NRNuUN129QZLFdzpEEfIuq9OzoyQjdcs+tdntVbAHrXIjnIcFk67XAbvsjeGUfSeW6
         TUOY9gRYyAtLv1ewadHbJ0ie+uNccTD8fHMKT8d3Aud/RObvPI0GOrHuu/KQeTjFPEHS
         NY7otoKpWCV8G5Fer5Vrnx169fnwyO1tHHp0188qyOV7sIuxhzqGYVpuv69rlXZPVf8n
         aqM03GpnYlNTYAlNeLYeFN5IPxHN1CYwZgiRPHqzudoCXwSFhAMe2RTtAUPgYL3tagwV
         ySWxkV7bkeqTW+eM4Qeq8HsDIOIoezdYIOlHRamvA561IcBjB7L9xhUVxNN+d/kajztP
         7Ywg==
X-Gm-Message-State: AB4q+uHBN4rle75Y87BVkjJdXoBdHQC0pEfL2aKPrTSopgiev4SGFZG8
	MNAhcCGnytLGad2faba50QzT6erSombYOFAHuOFQoCzfRH3D/PYpDkGz
X-Gm-Gg: AZFdTZfKF/xwtOL8KxV8JbZOs4Ik4WB2SMtQpdoW3U+etOrwrUvRMpGw0MyCnqpzNZn
	73osv+Cos00/4k9KIJnN4m0JAG+SA1pdyfdGSzypEuI2vKmaHB3RbV3CVSeBy7c5zciYzNrHi4N
	48gZ1p6Cr0vcZXUGOXGtZSa3owgz25Wi68CeRWQxz5jJ+ocSo8bYWp7FKag8c7yJLgmonbrkMP6
	etlr8l0Bdy99AYFTwYl9hobzNmkYM8/gj0RI7vS41hbukn+om8umMVkbu9o92cmRMOMo8tj+NXK
	Woft8qXkGRfWpZc4FLAN4OMpJOoWbqflYfZUtNTvsHzQFjvl9C6AkLn2A+yInlZMM+cdcdaRMR3
	t06i2OlxHmK+R6dvfeSL4KMFIK9xPvfpciMTA9VLxtYqPIr2fa+sPwSbFu45X7NOmyW5gGxwPdW
	/0b45pGK7oBkQCi4VDIq0rewg0GSaU4WD2k7ldVmwEPJEmx5ak1fppdK5sL94H9PM7KIjGLqKhx
	N4TmGMbEijEH33OP+hJQ5v1aeD6ddyhVaUZtIkKFe5mfq7G/czNE7h3FqUcne83pPP6xtxk/n6Z
	CbdCRnxz6IVKuT2j70OODo/2LJ+Ax8I9YvDmyCq29UA3wb0iUBFwFm60dxqn4GXCv9SmLYxoCMW
	I4eeMQH9o3M92nMsDAyxqYIFL2qHsvCYuc8kY7q8BiYHkv8OXRTTPDg==
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr22818763eec.23.1798519301502;
        Mon, 28 Dec 2026 20:41:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kenhou@kenhou.net,
	green.koala2979@fastmail.com
Subject: [PATCH v6 9/9] Docs/ABI: Add sysfs entries for hid-msi
Date: Mon, 28 Dec 2026 20:40:56 -0800
Message-ID: <20261229044056.600035-10-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229044056.600035-1-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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
 .../ABI/testing/sysfs-driver-hid-msi          | 303 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 304 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
new file mode 100644
index 0000000000000..94162179f2c6a
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -0,0 +1,303 @@
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the operating mode of the gamepad interface.
+
+		Values are xinput, dinput or desktop. Reads fail with -EINVAL
+		while the MCU reports a mode the driver has no name for, and
+		an unnamed mode is never stored.
+
+		A write also carries the current value of mkeys_function, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV while
+		the gamepad interface is not registered and -EBUSY while the
+		device is suspended. Writes return -EAGAIN while the driver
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
+		Values are macro, disabled or combination. Reads fail with
+		-EINVAL while the MCU reports a function the driver has no
+		name for, and an unnamed function is never stored.
+
+		A write also carries the current value of gamepad_mode, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV while
+		the gamepad interface is not registered and -EBUSY while the
+		device is suspended. Writes return -EAGAIN while the driver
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
+		Values are gamepad event names, keyboard key names, media key
+		names, mouse button and wheel event names, and DISABLED,
+		separated by spaces.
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
+Description:	This controls the keys and events sent when the M1
+		button is pressed.
+
+		Writing takes up to five names from button_mapping_options,
+		separated by spaces. Slots the write does not fill are cleared, and
+		writing no names clears the mapping.
+
+		Reads query the MCU. Read returns the names that are set,
+		separated by spaces. A cleared slot is not named, and a
+		fully cleared mapping reads back "(not set)".
+
+		This attribute is only present on firmware that supports M button
+		mapping. Returns -ENODEV while the gamepad interface is not
+		registered, -EBUSY while the device is suspended, and -EAGAIN
+		while the driver re-reads MCU state after a reset.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m2
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the keys and events sent when the M2
+		button is pressed.
+
+		See button_m1 for the accepted format and the errors returned.
+		Reads query the MCU like button_m1 does.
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
+		Reads query the MCU. This attribute is only present on firmware
+		that supports rumble. Returns -ENODEV while the gamepad
+		interface is not registered, -EBUSY while the device is
+		suspended, and -EAGAIN while the driver re-reads MCU state
+		after a reset.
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
+		Reads query the MCU. This attribute is only present on firmware
+		that supports rumble. Returns -ENODEV while the gamepad
+		interface is not registered, -EBUSY while the device is
+		suspended, and -EAGAIN while the driver re-reads MCU state
+		after a reset.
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
+Description:	Resets the internal MCU.
+
+		Writing a true value initiates, a false value returns -EINVAL.
+		Returns -ENODEV before the gamepad interface is registered and
+		-EBUSY while the device is suspended. The MCU reloads the
+		profile stored in flash, so settings that were never written
+		with commit are lost. The driver re-reads MCU state after the
+		reset, and button and rumble reads and writes return -EAGAIN while that
+		runs.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/commit
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	linux-input@vger.kernel.org
+Description:	Copies the working copy of the MCU settings into flash.
+
+		Writing a true value initiates, a false value returns -EINVAL.
+		Returns -ENODEV before either the gamepad or the RGB interface
+		is registered.
+
+		The settings covered are the M button mappings, the rumble
+		intensities, and the RGB effect, color, brightness and speed.
+		M button and rumble writes reach the working copy as they are
+		written. RGB writes are queued in the driver and reach the
+		working copy shortly after. Only this attribute makes them
+		survive an MCU power loss. The enabled attribute is
+		driver state with no matching field in the
+		MCU, so it is not covered on its own, and disabling RGB reaches
+		the MCU as an all-off frame that a commit does store.
+
+		Every write is a flash write against a limited device lifetime.
+		Write it once when a configuration should survive, and not after
+		every change.
+
+		Returns -EAGAIN while an RGB update has not reached the MCU or
+		while the driver re-reads MCU state after a reset, and -EBUSY
+		while the device is suspended.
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
+		Returns -ENODEV while the RGB interface is not registered.
+		Reads return the value held by the driver and do not query
+		the MCU. Writes return -EAGAIN while the driver re-reads MCU
+		state after a reset.
+
+		Writes are queued. A write accepted while the device is
+		suspended is replayed after resume. A write that fails is
+		retried a bounded number of times before the driver gives
+		up on it. The brightness and multi_intensity attributes reach
+		the MCU through this queue too.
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
+		Returns -ENODEV while the RGB interface is not registered.
+		Reads return the value held by the driver and do not query
+		the MCU. Writes return -EAGAIN while the driver re-reads MCU
+		state after a reset.
+
+		Writes are queued. A write accepted while the device is
+		suspended is replayed after resume. A write that fails is
+		retried a bounded number of times before the driver gives
+		up on it.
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
+		Returns -ENODEV while the RGB interface is not registered.
+		Reads return the value held by the driver and do not query
+		the MCU. Writes return -EAGAIN while the driver re-reads MCU
+		state after a reset.
+
+		Writes are queued. A write accepted while the device is
+		suspended is replayed after resume. A write that fails is
+		retried a bounded number of times before the driver gives
+		up on it.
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
index a5b2219bf508f..3cab859e822f8 100644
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

