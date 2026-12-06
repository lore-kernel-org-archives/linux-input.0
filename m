Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588688;
	b=Y1aS8Nd7OCEp7bRdWHOTt+OBkd8r64iIxmSBD2NFk/Qv6W4LP8kXmQ+xIUALialTKPk1
	 j0kgXc9SQYbf4BuwAAkDlxZt2pibUbvM2YSHJL8Osgx5T9gPiSu19EWHrzTap8j7Gm8if
	 F/fgN4DDdULqPJq2dDzwo5OauqW8cj16sFn338DroCe9aCjUsLX8gXgeZmMjm4nG+6wwb
	 YKKbqT18rtLeKaBllfe47w8PeGElectLB+6rGs3VhK271PyN+WFEVKCiGCZEsyacHg2In
	 HNtGVCa4Aa0KM/wJnG4MHzTBTkH5GWgpRRVD01rEoGiMvkTAGcSFNvPSwsmncSKjfIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588688;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vM3q3VC+qb5tZGsnpY8cZe4YJG7vkWmC5T0wAoZ+du8=;
	b=mLHXaFMttas43Yz5Bh41OIcA2+25JRPUgObClQ7xdhaDEjINI3yKr5XfkzP3j7Q34/nS
	 9P1FZvufskV9jK2EtbUkjr8yI19zvaP8nN2BFytnaR057oqp+Vp7af15/RDeFwtrI4u56
	 QLON96PIUYE/pJepJeWq2bx/BZYJale4o7lfegMBLZ+JnQr34+VlUng4pSb0vI17W4bH7
	 XRatBk3AGcURybojVlPiNfpK6XtDkqi6W81SemdvCXHhi0NnQFepnx9iLsF3gvVfjZIxh
	 m4WdHo5RNev10trRx+bOMdHu1KRnSktDef68p7mwdIwAE+eE3aai+LQYj3t0QeoJ+rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XD5cNgyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB5A606A69B;
	Sun,  6 Dec 2026 20:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XD5cNgyB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588687;
	b=dLWE7nu3zM4ePEOoeigNC1D0FNZDD/JMAjCxoCeW8Lkx0XqKcMN8zf6OzfDcl6FWxG+h
	 IahiQsuKL8GTgmA0JG3g4k1+byH3jzsVRMJbINI5q+rMFP3Fws5BGtUCa3lgYgqVIU7wG
	 IsdguGI2fJKLsLWgS3Tx58DD9nOCnum6J3Yfw3E53CW2NkNR5yMtBoXTa9Cpcmbk+W2pB
	 rWyNcvTXe9IBPemSYSQLigXpxBHo9PgK8BQREVEO7esKYfeUk8HHmI/w5jvAgZXhBb0C4
	 aiyteKD/RKc+AwqpLdfVVJpRIFQdtizNNjcm8iP4LNOGrT6U9vbx8/6L1K1Lz35gmyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588687;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vM3q3VC+qb5tZGsnpY8cZe4YJG7vkWmC5T0wAoZ+du8=;
	b=AXhlm2GVVwc1EUjSGr2vwHvmv9xdSw94hr/CjbtoqPXBFSiS34GGi6KkJCsj4CBDlK/t
	 bWCaD750rvOBgquSyIoNsR4Ty/pdwxFR5F2dHL3xVYyuCBfq1gyYshuR5svqKiWtugx+V
	 58ZXFd7oYI+uc3yDnrKw/awB+Fq1snUZ8Gf74xV6VyK0UGMlUwJIpJ5EmTKmLCe/C3yil
	 Fw9LCNfdoSByOdWR7U4EiYhqxymFtyr/ZN6tHchi3eyOYQUtHm7yqJnZObErsxQKNPyYk
	 Z7bGDiyDWgkCJgoXXs37EAEPGcOLGnkFiPq84Bp7lXSA4QGi5O9Ka6xWXGGqcpImt/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 777B11F00A22;
	Sun,  6 Dec 2026 20:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588687;
	bh=vM3q3VC+qb5tZGsnpY8cZe4YJG7vkWmC5T0wAoZ+du8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XD5cNgyB1OPXS8iRymZYSwruMHnMGucGkCyh/SK3xkB7aoXG+HFUjYM+a94/yUGM0
	 M2JbzZ2yIR7oo9TJut6x5jlZMMuLpBodJtD1PgSQQcV2aUDdj072KHr7ScYZ7zbWAF
	 19XvPvF7ZRoj+EDk2+WjjZp94fwAD0e7MI0LXGgwVoRwkV/xhgA+hRcvq3+129zHuN
	 okMnYDKAzbBod6zliSHFHPUyP554o3W3pOGGkIMk7Kdhq3XK3oAWyX9UDjgRxF+zvD
	 7nf2xFpcxfdDLWsDOD7DzezwHX3VHKUTqVlDXNXSnVUna++2SxOIb0yxdz24dNnQiB
	 z4WH+gE1n72Mg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 080B050927;
	Sun,  6 Dec 2026 20:24:46 +0000 (UTC)
From: John Iliopoulos via B4 Relay <devnull+jxftw2424.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 22:24:43 +0200
Subject: [PATCH 3/3] HID: amd_sfh: Re-trigger stalled first MP2 v2 enable
 command on cold boot
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hp-envy-15-eu0xxx-v1-3-1a989fda86e5@gmail.com>
References: <20261206-hp-envy-15-eu0xxx-v1-0-1a989fda86e5@gmail.com>
In-Reply-To: <20261206-hp-envy-15-eu0xxx-v1-0-1a989fda86e5@gmail.com>
To: Basavaraj Natikar <basavaraj.natikar@amd.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Nehal Shah <nehal-bakulchandra.shah@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 John Iliopoulos <jxftw2424@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588684; l=3813;
 i=jxftw2424@gmail.com; s=20261206; h=from:subject:message-id;
 bh=CJbsNNgBLjPGYXTuztiDqrThbYtY6UnXMNtRo6vHYdY=;
 b=NuJjiaJIfrZlES/hdte8i2nya2QgOhubZH/B322xfJQQiiW0bjEhpsaZtlxC8CKbon/2KL1ie
 6p1DqjQ7OKGB0MKqSsUETCAr71roil1z18byUc3ho9sp6jty1GFFm9g
X-Developer-Key: i=jxftw2424@gmail.com; a=ed25519;
 pk=kokTwlnFtTcpG8liv3lGUg+Y2tGGGteb56/A5axd8ps=
X-Endpoint-Received: by B4 Relay for jxftw2424@gmail.com/20261206 with
 auth_id=1770
X-Original-From: John Iliopoulos <jxftw2424@gmail.com>
Reply-To: jxftw2424@gmail.com
Content-Transfer-Encoding: 7bit

From: John Iliopoulos <jxftw2424@gmail.com>

On cold boot on some AMD Renoir/Lucienne platforms (observed on HP ENVY
x360 Convertible 15-eu0xxx with BIOS F.18, MP2 PCI ID 1022:15e4),
AMD_P2C_MSG(0) is 0x00000000 and AMD_P2C_MSG(1) has discovery status 0
(0x10055803) when amd_sfh probes. Sending the first ENABLE_SENSOR
command transitions AMD_P2C_MSG(1) to discovery status 3 (0x1005581b)
within ~2 ms, but MP2 leaves AMD_P2C_MSG(0) at 0x00000000 for the full
10-second timeout until a second C2P doorbell arrives. When the next
sensor's ENABLE_SENSOR command is sent after the timeout, MP2 completes
both the first sensor (~733 ms later) and the second sensor (~734 ms
later).

This affects whichever sensor is enabled first (normally accelerometer,
sid 0x0), causing amd_sfh to mark it SENSOR_DISABLED after 10 seconds
and skip registering accel_3d, breaking automatic screen rotation until
the module is reloaded.

When waiting for SENSOR_ENABLED while AMD_P2C_MSG(0) was zero prior to
the command, split the 10-second timeout into an initial 2-second poll
followed by a single re-write of AMD_C2P_MSG0 and an 8-second poll if
AMD_P2C_MSG(0) is still zero. Systems that respond normally within 2
seconds see no behavioral change, and the overall 10-second maximum
timeout is preserved.

Fixes: 173709f50e98 ("HID: amd_sfh: Add command response to check command status")
Cc: stable@vger.kernel.org
Signed-off-by: John Iliopoulos <jxftw2424@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index a2ddd1b5b1e5..8eb001963d46 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -46,6 +46,7 @@ MODULE_PARM_DESC(intr_disable, "override the interrupt disable sensor bit");
 
 #define AMD_SFH_POLL_INTERVAL_US	50
 #define AMD_SFH_COMPANION_WAIT_US	50000
+#define AMD_SFH_COLD_RETRY_US		2000000
 #define AMD_SFH_RESP_TIMEOUT_US		10000000
 
 static bool amd_sfh_resp_v2_matches(union cmd_response resp, u8 sid, u32 sensor_sts)
@@ -68,15 +69,20 @@ static int amd_sfh_wait_response_v2(struct amd_mp2_dev *mp2, u8 sid, u32 sensor_
 {
 	union cmd_response cmd_resp;
 	u32 prev_p2c0 = mp2->prev_p2c0;
+	u32 timeout_us = AMD_SFH_RESP_TIMEOUT_US;
+	bool cold_boot = sensor_sts == SENSOR_ENABLED && !prev_p2c0;
 	bool retried = false;
 
 	for (;;) {
+		u32 poll_us = (!retried && cold_boot) ?
+			      AMD_SFH_COLD_RETRY_US : timeout_us;
+
 		if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
 					amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts) ||
 					(!retried &&
 					 amd_sfh_resp_v2_is_companion(cmd_resp, prev_p2c0,
 								      sid, sensor_sts)),
-					AMD_SFH_POLL_INTERVAL_US, AMD_SFH_RESP_TIMEOUT_US)) {
+					AMD_SFH_POLL_INTERVAL_US, poll_us)) {
 			if (amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts))
 				return cmd_resp.response_v2.response;
 
@@ -100,6 +106,25 @@ static int amd_sfh_wait_response_v2(struct amd_mp2_dev *mp2, u8 sid, u32 sensor_
 			continue;
 		}
 
+		/*
+		 * On cold boot, some MP2 v2 firmwares latch the first ENABLE_SENSOR
+		 * command without writing P2C_MSG0 until a second C2P doorbell arrives.
+		 * Re-trigger once if P2C_MSG0 is still zero after the initial wait,
+		 * then poll for the remainder of the overall timeout.
+		 */
+		if (!retried && cold_boot) {
+			if (cmd_resp.resp == 0) {
+				dev_dbg(&mp2->pdev->dev,
+					"sid 0x%x cold-boot command stalled, retrying\n",
+					sid);
+				writel(readl(mp2->mmio + AMD_C2P_MSG0),
+				       mp2->mmio + AMD_C2P_MSG0);
+			}
+			retried = true;
+			timeout_us -= poll_us;
+			continue;
+		}
+
 		break;
 	}
 

-- 
2.56.1


