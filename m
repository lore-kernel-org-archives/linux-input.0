Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308040;
	b=RbFqvbxIoiF/4z048DLvzQZmZzE/gkXe8gSTcQrClE9ZwJx+SltDtX4vBYFekC/0culy
	 GXBO05ntlpAwRwkZZyNh6lInFgjY55zOvd0w1ulf5PC2d5hvuSrjlpfYOTYYiy67znrdJ
	 Ky0p49nhM1War149EqTYuofVgVL4U9sjhsEkBHxQrJxEGHawTDsfix7gHCMtUxO2PFX6M
	 VKwqOgCMXum5zkUlZRJySJIvOAKORE5gsMmJYM133t3grwMiOFDoTsXpR+li3NewAMOO+
	 3MjUfeOkeyy9BK1TwOFHggNfGuh3VyHvb5eKTxtgjbFdONdPOdFVnKnc2Xi2b/Nrpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
	b=NaDPkklksI/BhwGHF8POk8cM0/g75fYG2s4JyePyV8Wm2EFABBzqMpjskV6vSFTomxYo
	 ZyjruqRHKFCsVKpnCFb53U82W3EvNzwfPVXt57r8KLBUIHn30B7Wnv2mQ3gV3XXWKRoWc
	 4ziJOEBY5T/hvB5cMQb7gHmc4Q4/bEoGHXJZXwMHmEPuDt0BJBEDbpxnRkqFCp87f43ZN
	 qudyzEN0tW0+YJ7ScD4Bv1B0k32vNWFJ87uLbZpg2HFJa5FnKwcHb/SHQQUeUlNyUXp6t
	 gl8/Cno606vX2IzoPxUy8mclVfv5dp0/CeMPxXwYINL6IIl4ut2D4D/zVV6iKtiKokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNcJCFkk;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E10F606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E10F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNcJCFkk
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1032151f8f.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 10:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308038; x=1798912838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
        b=UNcJCFkkSi1nF+cd8LOwZzGpgMnY+INWTYj7igyCfYS2Mwx/aiKiR8aCncPIC75uqg
         GyA158RuNcgdOCSooMpUgrXXKo//BxiZZB6NaK9UdkTezzuZb8WW1yWfCyNawLX8W/Ky
         sxu5vkXEtNtby9Qso90OVdyyV/tqP6bqLLAA5xyNMMxIXVKa7KPOpouYbTsCW2nnR/aL
         3ieDt0lARiXz1vESgqrk7GFosSCQfqR/Zdm+X4qvvZFSZCMbL4p0SCxLVDRSfpM35xNx
         wVxaHiAh/qv6boke7RDloiGZKIramjgQ6Q9nT7Amkf2o30F5niwMaabCeadzSt+P4lLV
         W4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308038; x=1798912838;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
        b=X2TcZ2qQQUmsCVwudPnyzShTFBs9hph5JDnUQlIgPlHFy1G7uro0I8xpDLttrpHR5t
         3EXDc6vp9/HyQCM1nU3qDsLIrVL6mqZh2iryN/xRCW7JYxpOuqGkcO+NUdBwucDFjzph
         1szvn3l2wi1FA56R1/GpI8+yiA4miAtw5I3tozy3ranchku7LQsQSclVJWsO0qfyCaZY
         RBx0cs9XlSEEgmWO/UQ/9grk1MCDyjJhMKUZpGks/IIDuf1+aExV3/H/yTlVlXK1NtVJ
         RRSqqm35o6p0zKZYth77lajXi0z+yLgdflCRcvDUvUb2jioMntujxioaZP4dwLiw6TLb
         DqoA==
X-Forwarded-Encrypted: i=1; AL+hErEdAhV8PAUL3Gn7lwHpxz+NYw/b/cjKFoloDZ6DIpPA31Bx7uW0tMyH18qGuVu5xE+9xKlCeuDMGS/8Hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHICYEl1iakCzt7b1+IjlX6mRONB3YvfIpofIF1cP9xEuOcaccC
	DuqD1YLRVGr13xJyP2HqH3dHKEDTh0/mUUNHEkKq9WYn3a5ZMXcqPqG7
X-Gm-Gg: AZFdTZeOGKIB7NXAPy8bOGqgQt1KAlIcSaaq0oSIx8rPBxwjexm+WEoDz8ETOye1KOl
	pwPPsfxjwKKTAiDJ2c5aTfQ2/YfY0gJfnS92pxCHugmC8eW0oV6yv/UsX0gcwTUysehQ4BfC/PJ
	+ZMLIkOnxivLklHNGW7buzmbT8JD3ZTQm73nnvAgYpdkfcqiLofYdOE1w2HJy+WtVj0SpBR/u/g
	jHIj1qHYaoEDWNG63HHZdZhbQK7OzEVs/PSKYSbFb5RozGnmKFKVto8sbqTNCMAbiCwLIOPECJ+
	L3mHTb58CS06oaEXo4T+QT/9Vlnp3KjETtF0uIid3bAWy8N1Gt/9KlAwtz4daSAdDo3smYnvHph
	Ci1fgG/qQ3ieBjr2a9f3Oc1u2/T/4yg51TfFTj0UM6QWpExuqzxUJKStg7CBKa/oLccvW80ARDh
	M4VNXSzER1ZrmVRYciLXRgPaAiWQbFM7l6sztO4F/aBbm5H8U6QUuHBjQd5lS6gCtuuSTWqvrwp
	ENAheGf+A03LKhXIsrTIXcAhEBcMvt5IwL5L1UnZQDprCANElsFm6OYxVLhlsb7vonMLZ3u/XZ4
	10s6NEc0rdE8ZyQCt5XD7daootXTHyHTiMNOBgYZ1INDjkFE2Im9FJ1W4PRi2DhES1BgSdazW7Y
	7pMTGZrgsTCEL40A=
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr144457905e9.32.1798308038369;
        Sat, 26 Dec 2026 10:00:38 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm24521028f8f.22.2026.12.26.10.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:00:38 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: hid-sensors: Fix divisions by zero with invalid unit exponents
Date: Sat, 26 Dec 2026 19:00:16 +0100
Message-ID: <20261226180019.184316-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Unit Exponent of a HID field goes from -8 to 7, but a report
descriptor can declare any 32-bit value and hid-core keeps it.
hid_sensor_convert_exponent() returns 0 for the ones above 15, but lets
those below -8 through.

split_micro_fraction() then divides by 10^(-exp) stored in an int, which
is 0 from an exponent of -32 down, so reading a hysteresis attribute
causes a divide error on x86. hid_sensor_format_scale() rejects exponents
that are too large, but not INT_MIN, because abs() can't represent it.
That is also a division by zero, in this case when the sensor is probed.

Return 0 for exponents below -8 too, which leaves the value unscaled as
for those above 15.

Fixes: 73c6768b710a ("iio: hid-sensors: Common attribute and trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
Commit fd4c92bbd3a6 ("iio: hid-sensors: fix a division by zero") handled
the exponents -7 and -8. This one is for those out of the valid range.

It's independent of my series for the unit constants and the report
interval, and applies with or without it.

Tested on 7.4 in a VM with an emulated accelerometer (uhid), once with
each of those exponents. Both hit the divide error without the patch and
work with it. I also ran the conversion for every 32-bit exponent in
userspace.

 include/linux/hid-sensor-hub.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
index ab5cc8d..e0d8007 100644
--- a/include/linux/hid-sensor-hub.h
+++ b/include/linux/hid-sensor-hub.h
@@ -265,7 +265,9 @@ struct hid_sensor_common {
 /* Convert from hid unit expo to regular exponent */
 static inline int hid_sensor_convert_exponent(int unit_expo)
 {
-	if (unit_expo < 0x08)
+	if (unit_expo < -0x08)
+		return 0;
+	else if (unit_expo < 0x08)
 		return unit_expo;
 	else if (unit_expo <= 0x0f)
 		return -(0x0f-unit_expo+1);
-- 
2.56.1

