Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958533;
	b=iYmB0J2givKSWZ6nNg1fKJahbVBUENx4zpPBPK5+h4LKHNubCCWqzMf74dDrQ7fOF0fh
	 Z14wVzoYBrPsMpGka2tYnHpgvPk2ROsm3wc37RS6n4V0wvvOHI6r/MpRkxgKxgwY9eObr
	 z2FnGoO7Su6X6dmRfU1sL2ZbxubULaSkYeq5wTtqmSqHolOQbx85A1wLScdSLnAJpiRyQ
	 PM4uYCcmUN+gEHd4MjxKa4ckGy3kU34qTLBeEU4oxejqlwwR55tuSkmcUnMG8/Dnpx4l+
	 frEvH/Z+JMicFYVjMjgymACP1Bf3jfSakgoieU07yFjFlJeaYkwBvjfNs6loePuH0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vhtgp/mAtEepXORT1CRzJ0rtdOjcL27xCtQ8dm6h2+w=;
	b=Ezvq+cGDDN+RgXYrLBIBd0PwW4X+CUWcdqKuEnA18sT506ikiPGdZdBYRhfA8Z78aefv
	 AcoRaYeKPOJNd/yjyakKlnJ2GcOEfp2QyoZoxpGBAsS8tzxE9eK0NUWdZ2f2lU690RY0L
	 VxFO4WyMNbKYTY7kZYQ2OEAKL5LKw49KoD6HUCnUo87fqRQ4/lOoWo76KYDALyW+Cj7u0
	 4nhjdMOdb9IQMBQjZWOW688xdvGfSGDywiDbshwqJ2c+H1MTBJLmcGGDV93jL760fgVF6
	 SkV5+oaV6FDq7a6VZkZkwfeqQhb26NvioyOTmcU+mURcMyoWJqp0U4luOTfCnCuM0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw1S5VN8;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49616606A6B4
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49616606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw1S5VN8
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso815872eec.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958531; x=1797563331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhtgp/mAtEepXORT1CRzJ0rtdOjcL27xCtQ8dm6h2+w=;
        b=xw1S5VN8imDNYTLkLi6hpPM/JCTAMizUZlWMw3Vb8vyFNRIJi/RJkBwxO47xzN+ywU
         sPoi5MEB7EiXpz5b98Dxgj6a+mjJRfDiAqXEILHCzqAw8GCqR91uEWaoP8x85s/0axg/
         WvBLbWNm9l6KO4CK9tjia1b7C+6Hyfc8edS6MyRJnmzBRWzfiQCn7gfNqLePXyoVXFJk
         O8AwJp87Ogt3J9Ol1+ccatVPTWSpl7/4t1u2hgVV4NlVzgvKSgIpJ+cq69ztFVRgz4fH
         bNhObsoVEgkAQjguKyN1ER9HWdwmqAI6AnKMkkQwBc8JQXzXgCdamXYP0CyF5FME/V/N
         LyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958531; x=1797563331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhtgp/mAtEepXORT1CRzJ0rtdOjcL27xCtQ8dm6h2+w=;
        b=FmGUEUNPM7QFeX4034MZs+Apxu4og8HW4BJX8BqrWS9f+VfGwslLOMLZYyJPG2eEUg
         Amazw9M69edOg0yrIPv8uAAKV4d6NVp8OclBPsI+veZA2ewu7vbJJogVfbzQ9WBeigPy
         S8Mc9MPUQtZ5tkw0aY6eWIvk65j0oh1Xk29/yJAn8zrCU/9FPDC9jsah3RikmFI+6mxH
         NmUJOxznME/Wf21W3wbXbwj+YeEdpDcWEJEKctObccciEMMGrChvI5McdIoa2K4ZbUNO
         aMmorI9jUFal/KT9QKLAcJWHm5px6ydZE2AUmOGHft/0tFghq5DKRpIGpGVvN64PdiiX
         Pw9Q==
X-Gm-Message-State: AB4q+uGuj7zwlXFBeKw1G2lk1QQFrn59pFELgwIzuYitxLKxQbbH+r68
	bF1QMFDAVKjjiaaVGP+nlzSjWwK4mYsEfPFEYTRaHtUlnJS2sxQgx+0z
X-Gm-Gg: AZFdTZd/F5UzMSjhAZ1ULm6ptzqVQ7q3VGhRHm0MhO8jAmbuOexbBUoKzuFFW1uxz6H
	NrItpt9c2jiHstC1AZWGCiVSsRIeIiK26wEDDRaj8xOv+t0bViBMAirg2VcdLEs7ZUYC0wgWoq/
	d8AzIXnye2d4EXBjrbZ0ikSp0s1Kubter63e64KAP+UxmfRDoIqDPE17UM2wgbA2iwDcbLTtRoK
	lJIcrAVdzM+2s/zFVsbgn9SP7FWjF551UYV97Ob6bA6HMnvGXX8ZUCRAugA0nbD7fqgOIS+m3S4
	4YhhQoaY8L+rUPiJZcHIfmYAgXCQivHxG0zxRamhGm4zMXocjghGHvkrcoKPoIUPBdRU5Hkw1sR
	zNzVePPLr9Gt1C7aD+97OOvXdFXKWX16r/2bezbDayHMVZpivhMBJ493Xq9x2WJYvtF3R/QZqFS
	Re074q+LfyrWjCVOV/5Q1VMpkhAGDM6mOOWCfswP4ERRfzCUfzM+IRaazk6ZGHRenUDbCyAWm2b
	9Fcb3EFSjFvdRh9MLyv0bKxpnbPKdXb2Wt53nVli5oXsrilZa8t4/HnOVAc7uHINrsaK2r0KzRt
	9sUzxXP0fAXb6ibBl1TX23l9nBqkaZLZ6w9BRh88Co7t4WU1VlNARF66lu7/ZD4OgjyPm2WqKBq
	dXl7yV0yeAWHkczp6Ae8MnxTNneYBdg==
X-Received: by 2002:a05:7301:578c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389e34e1ed4mr1158349eec.2.1796958531367;
        Thu, 10 Dec 2026 19:08:51 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:51 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 9/9] Docs/ABI: Add sysfs entries for hid-msi
Date: Thu, 10 Dec 2026 19:08:44 -0800
Message-ID: <20261211030844.1379480-10-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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
 .../ABI/testing/sysfs-driver-hid-msi          | 270 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 271 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
new file mode 100644
index 000000000000..4a6f67aaf850
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -0,0 +1,270 @@
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the operating mode of the gamepad interface.
+
+		Values are xinput, dinput or desktop. Read returns -EINVAL when
+		the MCU reports a value the driver has no name for.
+
+		A write also carries the current value of mkeys_function, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV before
+		the device state is read and -EBUSY while the device is
+		suspended. Writes return -EAGAIN while the driver re-reads
+		the MCU state after a reset.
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
+		-EINVAL when the MCU reports a value the driver has no name
+		for.
+
+		A write also carries the current value of gamepad_mode, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV before
+		the device state is read and -EBUSY while the device is
+		suspended. Writes return -EAGAIN while the driver re-reads
+		the MCU state after a reset.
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
+		mapping. Returns -ENODEV before the device state is read and -EBUSY
+		while the device is suspended.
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
+		Writing a true value initiates, a false value returns -EINVAL.
+		Returns -ENODEV before the gamepad interface is registered and
+		-EBUSY while the device is suspended. Settings that have not
+		been committed to flash are lost.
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
+		Returns -ENODEV before the gamepad interface is registered.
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
+		Returns -ENODEV while the RGB interface is not registered and
+		-EAGAIN while the driver re-reads MCU state after a reset.
+		Reads return the value held by the driver and do not query
+		the MCU.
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
+		Returns -ENODEV while the RGB interface is not registered and
+		-EAGAIN while the driver re-reads MCU state after a reset.
+		Reads return the value held by the driver and do not query
+		the MCU.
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
+		Returns -ENODEV while the RGB interface is not registered and
+		-EAGAIN while the driver re-reads MCU state after a reset.
+		Reads return the value held by the driver and do not query
+		the MCU.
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

