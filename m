Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588687;
	b=omxbZUmJW5q4YNOnlfqkQIir8Q9t/K1ZnVFq3PAxo/7Tk7QEDGNBgLki3UFMYfu19Qcs
	 NoLZyvI57OdLX5I37MCfHQGXc23j8IYc6dEn8SQlW3I9kGyhIBAQ9IufND+q8X4F6orfQ
	 JeoO8gSPBJDHA3sqvsITxpTB0qU8EqwhwS3u+6YQ8GoQnScP2IsTYLRjIOECyw11xb6Gc
	 0iMTpBMFPnFLF5sphGZCCdA9dt19ebvadAEpQuKLjYZ6yFBsYV0uXHHrajwCrRBJYNguI
	 c4Ghc0AdlnL9QE4/o7Jo1r0OSWYsTg0Y7i5FmaUpH2B6jBIdlRtRU2En6/OynAp3jTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588687;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vqillJRERVsfqa0ObrKc1rMFaWwA6b/Qe4lVFxKMv/0=;
	b=1P0gwg5Tn0YeuqrdNVFTx+dRhUOMK+iLYdxDUel1ie8gr96wiMria+0iH0ZXRqOiJmia
	 HnqgxWFPYzP8368yOLEkolr/QjiQr3FxtNbsd40eE/BGwSOZwpJ6vGPkqSPtXoHjCkg5z
	 1IXvlHHeLO+IpBV4cryn2sx4/kI9+oZozgtZ+g3W47rzpG14oh01gcXNYPx5J+XR2lvAP
	 cFP74pBdwTzYt87+2Qk6FAo2Sx76sEKQ7k6u+Y76x5O2DT0mlJZEfFQaGbqJ0pvTIsskI
	 +l55n8XhAXjuMKSyfyIOVKjBiLoZ5vbYGmEJ9YhgDy0cGqoXGIV0L2fED/qliAG5v8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wg9ImX2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D407606A330;
	Sun,  6 Dec 2026 20:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wg9ImX2T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588687;
	b=fXKHje0b/5oHEZ0CqdJcRlZOZT+kE421W+jb7fIJzGeyM4bpvF+ttnJ7SBAfyU9dDTZ9
	 XMD0aZ4UyDtf6PAuwxfksLNxH+mnIdYVEJPtHh1KNybnnt8PmHLkAbxMmsBgU8yKoh+Xr
	 A8v4JtpPfFLkPILk1Jj3aL0N4x8GD5+rKorOzHnKu5E0Wjklacghhp/9wn6qW/awYVmTy
	 mx3iJb10gdQ5xKpdHXQSFA0dp3L/F34mR0rRuxca2WYmuXGZemTip5iDkYNvBhyrdY2XJ
	 zMyq3+v1GaCDXBP0X4hLVmVpdYGjPWGlMg/aWcnv2/WAmE5l5aSgqS8jZTo/tozIRsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588687;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vqillJRERVsfqa0ObrKc1rMFaWwA6b/Qe4lVFxKMv/0=;
	b=HP2EaEqo/kBbbcGNpmPDGEgNsC70DH9i1TMMalZWdhVIxh6cbkIJYXjlEWIYh2rtIKXe
	 WGVbUzX7+Pt/3w4ff4s3C+AXV6Mb8ni2Bm76et1VBuQrYQYzcsqIv1DXZRzWBGU4k9YG+
	 cMRo/TXbWohUeVy9Z+dSGydbu4zNdmoY+hj/NmdQknI1w9hkSU43a06Qg6Rp1fQ8G15+4
	 c4KJdtsw4/mJfOhNTb8ktYn7h7/Tq7z97GniWn4wg/uyuW9hPkD13qV8pzEXoWN+FhFt2
	 qwjB8e+3zV9n1v9d9dGsY0cJChgREJr/3rL5VLxea/9PE/vzGjWzet4Wa7vhT6oXEUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CF9A1F00A18;
	Sun,  6 Dec 2026 20:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588687;
	bh=vqillJRERVsfqa0ObrKc1rMFaWwA6b/Qe4lVFxKMv/0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wg9ImX2TJIqZCLaj8s520xwuPE+LWqcJ9WYBX1mT/gkEBMg5bUInw8t3rr7N1OQfA
	 6fqs8uQfUB6On+6WKpgCtz5JnAanhLAcg0Zz5RwOg5V4CSI0Mcwz3zbERkEDtiDond
	 lLz6LAdOOgWoIB88L16eN4lbeSSjRAfsO1Sr8XruFnFVa5bN+xEnI8eNbBQdRefRsk
	 4DVtkKtnwQfgwgoq0sKSbE7Jfsut/I02r+F3Iw6DUWPOdBLkStrkEjGeP5kfmHL5fV
	 +tmAl6eXuRfrcXZ7nP2x/pliyi5zdEQ52P+vPymri2c64cPCc1ch2Yr19hzuD3TxSq
	 BdHirNG5eApqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D14FD5091F;
	Sun,  6 Dec 2026 20:24:45 +0000 (UTC)
From: John Iliopoulos via B4 Relay <devnull+jxftw2424.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 22:24:42 +0200
Subject: [PATCH 2/3] HID: amd_sfh: Handle MP2 v2 companion sensor response
 overwrites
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
Message-Id: <20261206-hp-envy-15-eu0xxx-v1-2-1a989fda86e5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588684; l=5964;
 i=jxftw2424@gmail.com; s=20261206; h=from:subject:message-id;
 bh=0/Hk5PIBzM3FS8hrmQxDio1odX8BroHLFw60UYU1XlA=;
 b=D+n8KveSsZf7Qd7QwMEMc9a6mQ9JFReQwDuefJewbIIvlVps2DYLJ2SDL6wQKUYWhMOgFnBkC
 zw6CwOktU+ECx/a+vJ0taf5ApwxYJKE0Kk5ifvE3NtsfLHOHDF770lQ
X-Developer-Key: i=jxftw2424@gmail.com; a=ed25519;
 pk=kokTwlnFtTcpG8liv3lGUg+Y2tGGGteb56/A5axd8ps=
X-Endpoint-Received: by B4 Relay for jxftw2424@gmail.com/20261206 with
 auth_id=1770
X-Original-From: John Iliopoulos <jxftw2424@gmail.com>
Reply-To: jxftw2424@gmail.com
Content-Transfer-Encoding: 7bit

From: John Iliopoulos <jxftw2424@gmail.com>

On AMD MP2 v2 platforms (observed on HP ENVY x360 Convertible 15-eu0xxx
with BIOS F.18), enabling or disabling a sensor can cause MP2 firmware
to also enable or disable an internal companion sensor immediately
before or after the requested sensor:

  - Enabling gyroscope (sid 0x1) emits 0x00150348 (sid 0x15) alongside
    0x00010340 (sid 0x1).
  - Enabling or disabling operating-mode (sid 0xf) emits 0x000d0348 or
    0x000d0358 (sid 0xd) alongside 0x000f0340 or 0x000f0350 (sid 0xf).

Because MP2 v2 reports command completions in a single AMD_P2C_MSG(0)
register rather than a FIFO, when the companion sensor finishes after
the requested sensor (or while the host is sleeping in the 500 us poll
interval or preempted), it overwrites AMD_P2C_MSG(0).
amd_sfh_wait_response_v2() then misses the requested sensor_id and
spins for the full 10-second timeout, falsely marking gyro_3d or
operating-mode (and therefore amd_sfh_tabletmode) as disabled, or
stalling driver removal and suspend for 10 seconds.

Capture the previous AMD_P2C_MSG(0) value before issuing start/stop
commands, tighten the poll interval to 50 us, and when AMD_P2C_MSG(0)
transitions to a valid (status == 0) matching response for a different
sensor ID, wait briefly (50 ms) in case the requested sensor's response
is still arriving. If it was already overwritten, re-write AMD_C2P_MSG0
once so MP2 reports completion for the requested sensor.

Fixes: 173709f50e98 ("HID: amd_sfh: Add command response to check command status")
Cc: stable@vger.kernel.org
Signed-off-by: John Iliopoulos <jxftw2424@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_common.h |  2 ++
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c   | 62 ++++++++++++++++++++++++++++----
 2 files changed, 58 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_common.h b/drivers/hid/amd-sfh-hid/amd_sfh_common.h
index 4481a50359de..4c5ed184d9f2 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_common.h
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_common.h
@@ -70,6 +70,8 @@ struct amd_mp2_dev {
 	struct amd_input_data in_data;
 	/* mp2 active control status */
 	u32 mp2_acs;
+	/* P2C_MSG0 value captured before sending the current command */
+	u32 prev_p2c0;
 	struct sfh_dev_status dev_en;
 	struct work_struct work;
 	/* mp2 to protect data */
diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index f70669bb403e..a2ddd1b5b1e5 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -44,16 +44,64 @@ static bool intr_disable = true;
 module_param_named(intr_disable, intr_disable, bool, 0444);
 MODULE_PARM_DESC(intr_disable, "override the interrupt disable sensor bit");
 
+#define AMD_SFH_POLL_INTERVAL_US	50
+#define AMD_SFH_COMPANION_WAIT_US	50000
+#define AMD_SFH_RESP_TIMEOUT_US		10000000
+
+static bool amd_sfh_resp_v2_matches(union cmd_response resp, u8 sid, u32 sensor_sts)
+{
+	return resp.response_v2.response == sensor_sts &&
+	       resp.response_v2.status == 0 &&
+	       (sid == 0xff || resp.response_v2.sensor_id == sid);
+}
+
+static bool amd_sfh_resp_v2_is_companion(union cmd_response resp, u32 prev,
+					 u8 sid, u32 sensor_sts)
+{
+	return resp.resp != prev &&
+	       resp.response_v2.response == sensor_sts &&
+	       resp.response_v2.status == 0 &&
+	       sid != 0xff && resp.response_v2.sensor_id != sid;
+}
+
 static int amd_sfh_wait_response_v2(struct amd_mp2_dev *mp2, u8 sid, u32 sensor_sts)
 {
 	union cmd_response cmd_resp;
+	u32 prev_p2c0 = mp2->prev_p2c0;
+	bool retried = false;
 
-	/* Get response with status within a max of 10 seconds timeout */
-	if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
-				(cmd_resp.response_v2.response == sensor_sts &&
-				cmd_resp.response_v2.status == 0 && (sid == 0xff ||
-				cmd_resp.response_v2.sensor_id == sid)), 500, 10000000))
-		return cmd_resp.response_v2.response;
+	for (;;) {
+		if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
+					amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts) ||
+					(!retried &&
+					 amd_sfh_resp_v2_is_companion(cmd_resp, prev_p2c0,
+								      sid, sensor_sts)),
+					AMD_SFH_POLL_INTERVAL_US, AMD_SFH_RESP_TIMEOUT_US)) {
+			if (amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts))
+				return cmd_resp.response_v2.response;
+
+			/*
+			 * MP2 firmware may emit a response for an internal companion
+			 * sensor just before or after the requested sensor, overwriting
+			 * P2C_MSG0. Wait briefly in case the requested response is still
+			 * arriving, otherwise re-trigger the command once.
+			 */
+			if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
+						amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts),
+						AMD_SFH_POLL_INTERVAL_US,
+						AMD_SFH_COMPANION_WAIT_US))
+				return cmd_resp.response_v2.response;
+
+			dev_dbg(&mp2->pdev->dev,
+				"sid 0x%x response overwritten by 0x%08x, retrying\n",
+				sid, cmd_resp.resp);
+			writel(readl(mp2->mmio + AMD_C2P_MSG0), mp2->mmio + AMD_C2P_MSG0);
+			retried = true;
+			continue;
+		}
+
+		break;
+	}
 
 	return SENSOR_DISABLED;
 }
@@ -72,6 +120,7 @@ static void amd_start_sensor_v2(struct amd_mp2_dev *privdata, struct amd_mp2_sen
 	if (info.sensor_idx == als_idx)
 		cmd_base.cmd_v2.mem_type = USE_C2P_REG;
 
+	privdata->prev_p2c0 = readl(privdata->mmio + AMD_P2C_MSG(0));
 	writeq(info.dma_address, privdata->mmio + AMD_C2P_MSG1);
 	writel(cmd_base.ul, privdata->mmio + AMD_C2P_MSG0);
 }
@@ -87,6 +136,7 @@ static void amd_stop_sensor_v2(struct amd_mp2_dev *privdata, u16 sensor_idx)
 	cmd_base.cmd_v2.sensor_id = sensor_idx;
 	cmd_base.cmd_v2.length  = 16;
 
+	privdata->prev_p2c0 = readl(privdata->mmio + AMD_P2C_MSG(0));
 	writeq(0x0, privdata->mmio + AMD_C2P_MSG1);
 	writel(cmd_base.ul, privdata->mmio + AMD_C2P_MSG0);
 }

-- 
2.56.1


