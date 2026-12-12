Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060688;
	b=r0NjQJUfC5R8pLcpdwqc5qZTHAmKWPQVDe9fUeQ3yXF+UBOFYnKGx8EFY4aNLjQMlunR
	 essWh0d7S75p+6+5vM+HqvswG7J8HGz/kQebGTjwwwMW6PdCTqIQd86H7ozsdrkMVbFnn
	 xCszMl5I8qH3Z7xrLlTTuMDf2R/EvYSh46SbJDE9x8AzcC5NsJMAlFtl9P93LH+7ahC6M
	 lIQAbJDwXZGwFZs/3QLiHiHTnabpAbwfcttUjitfFNHVFEcHUfZVD2T+foiRD3ogvKpT5
	 X8R3xKd0uuSGi2KWZEYut/yS5/Cg06AOVlTTDJ6qxkVdaT76hGZfJYFRFicIAiKrH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
	b=i9g/9AggGyjiI3Ja//GAghfzeW37oowEIiUAlpRyP3DnkBWYAX53SJXASWJkotZjD1X+
	 S3Hkfmap0rwfXDKxASI1qO3SPqTndC863YdCaDVhH2bWfX1PaGxGW6VvpGuDtUUZ/XJJu
	 GkbQBeU0e6s3d1YFfg1Chm1i0iyLn4tWH2VCB5sHPooS/baliePGo6Zx4yLELIbF3txaj
	 9JJTh+hRKPZXZe2liRS+PL8SDszkqwY2J2BNHcBJ1waQwuc9xmuXW9iWEznDtP64e6TrB
	 CifdL6mVUKghYlkFuzPBN7vsG9SEyI8PHpKjlhTICNP7/b0iwF88IEIFoZMGAZl2JFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R97UlP2m;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26553606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26553606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R97UlP2m
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so2490133eec.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060687; x=1797665487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
        b=R97UlP2mhCmTnSLw4AoXqVKrT+Z8yWcMHaqytD9q3uAgwzLbpI8gOUgLvRtIL1JXcA
         cae71vwO8oOpruszVBOV9Hy+rBHtATFDq1lAg9eEz9QMw5XfkwaT6a6SL8w1ZRA9NjAy
         4OiMnJIbJIHgPkZ6fPasrO3/ssJK8QmrDsBu6UJPTv4SO29oGl8BEpOFHu4tD4FKc5So
         EjkNxgzP7ceIL+8zNP/i4LFnDQ1mU+TDvvbEjRJdyXyEjJ2//kLqMk2SpCOLwTvfsFD4
         EuZ0id7/cpDBAYGpHoJUq0FAKycMvRCCRiJ3Ajjhke0ypiE39ZbGqI4A2Jxgz2dowfMs
         CgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060687; x=1797665487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
        b=sTEJjIj0m3acc7udYNjcKNw6JgjDZKotGcgOb3d/nPnY3FP/MhTPZ29I5yJDo3K2ul
         8c1yNnaBToD4cO1NXHB8/peZ1eubs049RPGqlf9VHiArwtgsHNod2Fe6Tx8oSyDyFBXF
         WOr8GtpHuyi+zTV5NQsbwpWuwpOqi98aNzpuKYJG4XrBIRylUx+b/4LBE4GH2f9FhiOs
         UPiIG2hQqMsWbC7bDyBG3nmeFTgtXkIle3fcj/hep0k1aOdS1DyOmGh5FCKWUuI5bDdg
         0YGwMZQCXmqVP+fabY2rDnoHhoPLUOaNp1kbSKXSdHigPL7UNyDyKl1DBfyu3DmO5Cfc
         ZaHA==
X-Forwarded-Encrypted: i=1; AL+hErEQcGJQcAx7E3hGiQH9h6BoOVcDDmgu10yBX7hNtZ1/x4Fk1f4XYVixoJDTgL55fdKjUQQog6FdWcU/Fw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jcDsh1mwgCS6IHuNxZinsKXmB7LwE1LzAbRuvyvLaZZPvjuvF
	GJraXW7dDEHGHkI4qTCC4OjR3lSDMZ7DNprnf8T39x1Fd8rkBMi4NCTB7rbDrg==
X-Gm-Gg: AZFdTZfRJzS6vox9V3i4YdOk192KcQ6iPqQ0OnK7ijrZ3ct6Tj4qym6t7yoiRJg8YUw
	ou87oDPK/P26WFbEQUf3bPdrOoUQ5BP2TUJP/C/wh2Bb/HiRBAz78tw8pts/JyM0H38rxeuyjAj
	iBRpikRVpLeQlr+ZBBdNOc9P72yBPDPANkg91vB3nfcsR/H+I/bPwiJ0P/pgSiOg/+DNjoZ/SF+
	Z1hLlvHaFLkpLGEL/1LktZGmQjEdGqJLUVJPjGyXYR4QqPVt5+s2Bfd3mixG91WWk1f7oIoAHI+
	/rP1OqSNGYPwJTI8qjsQ3/cVCX9vqGEEYQH6nGTVFC/MqDSBpBcR8I0sUCs6xsb+Na9kn7LGK5+
	vCPOuzLOaD8nVGhH0sKZPWzdAwAUQ6TPmKp7WjfEEZgO0gmyoS/fHcD7AhvjyDVPOOghlPpfjB+
	5KwVAkbVd5phYkmCRDP5xFbT/etDcrExMjTghvRYx2ykE9nUYba+IgyxrQciCDJVUvvKra3tTb4
	C1hb9tjruaJq3nVQOQyqxQt36SkfU52wITVxmew6nqJ4f8Bhzfu3rqMCeZsUB8zjZY//7tLINH7
	7NYFwSPXiEfaRXo9LLzjnBf6546pJMrlCSN+xmPgFKizZ196ISnUb5if
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr196897eec.13.1797060687152;
        Fri, 11 Dec 2026 23:31:27 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:26 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1
Date: Sat, 12 Dec 2026 13:01:09 +0530
Message-ID: <20261212073109.16992-3-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

On the Dell Inspiron 7405 2-in-1 (Ryzen 7 4700U, BIOS 1.20.0), the MP2
firmware does not respond to sensor enable commands when intr_disable
is true, causing sensor discovery to fail with:

  pcie_mp2_amd 0000:03:00.7: Failed to discover, sensors not enabled is 0

This matches the behavior seen on the HP ProBook x360 435 G7 and ASUS
VivoBook Flip 14 models in dmi_sfh_table[]. Add a DMI entry for the Dell
Inspiron 7405 2n1 calling mp2_disable_intr so interrupts remain enabled
for MP2 commands, enabling the accelerometer, gyroscope, magnetometer,
and operating-mode sensors.

Fixes: b300667b33b2 ("HID: amd_sfh: Disable the interrupt for all command")
Cc: stable@vger.kernel.org
Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 25a5210..875f414 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -335,6 +335,13 @@ static const struct dmi_system_id dmi_sfh_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "VivoBook_ASUSLaptop TP420IA"),
 		},
 	},
+	{
+		.callback = mp2_disable_intr,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Inspiron 7405 2n1"),
+		},
+	},
 	{}
 };
 
-- 
2.56.0

