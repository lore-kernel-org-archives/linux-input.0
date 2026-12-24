Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082545;
	b=LP7217JhNv6CrngrTv6LRutVCCfoOWffnaGVEvdjWy646oHIZekwD3IGQ4O96RPecOIA
	 MsDk738nPEFpXlH4r9euVRFBLA0CTYaedRFqu/xXeOM6Mmoev1kuGpZyjlagbnvzWvuNH
	 TNx6Hg3s/PWIBCkUsjf0Bn02eFJx5mmzFhdulPgrQeJfuCZRNG4Tx8KM8YliMn7zIH7bg
	 /Sgfunphp87KNCWNtxPZz5xh0CnLCVImnVStDy624SbjuEuzur1P+zBIa8F+u9NLjDLcu
	 9PoNfWW/JdKxePot8tsQ4RnUSiYSHVkhACgPgeImL2DLALspmI7wevWRAAmf3UAeFMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082545;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oX1J2dWpyFsX9rMFjNdLOei5ureRTigeaQI48qeW+kI=;
	b=QuNA5B044gmmcP+lP1xYCWvjpkkbDGj9eZH/1ejGk3p0SMgmj+x88VHrRshisIv1V9MG
	 6XahfGEbf/BM2n/b9Uzsug2826mjPdT/vpAtNSH6H4FacIM9c+xiOb6C5h0u/GSliIJcn
	 4UqFXTOwN5S0fo0M5bdgbVW/PPSlbK/0biG9tiRZSbMMoYkDdJBrkbtcifTb15TszJRWU
	 pgx8tXG0IcCWYtD7biQxlsr+Mr2WEutFxIY8OeQ3qqTuddvzvHsJZ7IkplxuK9ptKkTJ+
	 H8qA4TxbPZ4AWuqSANOydmjlm1Cx0tJkaZwUrLCnSlXaZRxoPMicAcfFMl4QTxAHKtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJVDYS6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F76606A680;
	Thu, 24 Dec 2026 03:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJVDYS6x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082545;
	b=KKD3pXwjq8YntiXyx5BYlyPdKCJdx3Kpq9+iKSSTOJAzY/Y6LnEcDiK2AjsS0TCfQSjb
	 Xjzad+kJXQns4b0Fosnf2HFq045P+KEMr5DAQdn7gQ3fAbDKAPEtR3ScrP+GU5K2yag6/
	 SG8umBdQ+DJNrc0Xevxc3HrIV215Ba5nd7fo0IE7pbBLWKcIOjILwEYfVi23EPAHL4YZS
	 zk9ZU+SdAChppSUSL6W7WyqO1iSDM1EaIO9Nc46aa2KvWyySYlGGI/PAlZ1VESqddqmxi
	 skPaWpJCb2At6s++feJko3sYKY547uz6O9IOHpCSOK+9SS70hgI+Qu7UVBwwWvVBRiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oX1J2dWpyFsX9rMFjNdLOei5ureRTigeaQI48qeW+kI=;
	b=DFVtBspYMciLeRJ+gcqbNalbZP/WS5tMyXJG2a38VCQB4DdyFGiSmR/VP5u/HkHht5wh
	 mxJ7HKrDEyZt9tbVRqt2p+nXAptrJXgUjCVYJJjWLjCgHIYS1OIazswubACB1AI+46M5i
	 7uXw/EwwyHp4rbk2BNzMJjm0bWzVGp7HHgg2KHYoql6vJDWqQLoQXuq81CwSFjpiwpMhe
	 ES5Z0A6n/F6o286B+f60sST7nv4AJn1NQwIA/H5gFlKd1nLd2umEQKZvoKZ11py4cf1Bj
	 FUVPFFYU5WaSjNwHY2k5G/QXWQmVmU1K9NcUcnBAcTjuAlNglqa2CAhTBcQCdSFkcHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8B931F000DB;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082545;
	bh=oX1J2dWpyFsX9rMFjNdLOei5ureRTigeaQI48qeW+kI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KJVDYS6xXClkXBUcpDF1U4LZbmXWaFEWCwfKHWljAyUcbjsMBSFonyHYagvfHjbrX
	 +2EFpVEzjKmfBhNQeZVjgv4jq4keP/jVRlIgwmocxH1wPb4MtEBazv5G9pZBBIUBVf
	 mR5mXSIPZeRHV6LLOqk+jab/8guYPImyVHbXO13fLC//vpxWyFKCk3m+CETAsGTkBx
	 2vW6cQr57bkvElDMrqKff21ZOZ9vgnMt9Kp5Iwz1luhvuW0R+PbYCvFHY5kFV7p/1O
	 VcjICLRow573bdKksNn+9NRJq5kchyZfW+rzEBIeClIMvA1y7Nmc3rqhE6kPVKejon
	 y/PY/6d/VfBig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AA22572F4;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:24 +0000
Subject: [PATCH v2 2/3] Input: synaptics-rmi4 - keep supplies on in suspend
 if wakeup is enabled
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
Message-Id: <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
 Vincent Huang <vincent.huang@tw.synaptics.com>, 
 Abel Vesa <abelvesa@kernel.org>, Casey Connolly <casey.connolly@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082543; l=2595;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=C91/m+vYOhdtXw6LqOAO2w5SGlQULfjQ00Gzo0vASnY=;
 b=nJSkGGP7v86uXYwmo+Y3WqQ8uvYNbq1hUSpzSjY6xNPFi1QtynpH1C5Kg82sRsKoeWACDGPK5
 xB1Nka79CRnBTzg3krOzKEiFKMYfIYmR01Md7lQO3PKLeO9Cr5kaMsN
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

rmi_i2c_suspend() arms the attention interrupt for wakeup through
rmi_driver_suspend(..., true), and F01 selects its wakeup sleep mode,
but the function then disables the vdd and vio supplies. An unpowered
controller cannot report a touch, so the wakeup it has just armed can
never come from the user.

On a OnePlus 6T (S3706B, falling-edge attention GPIO, vio from a
GPIO-controlled fixed regulator) with the touchscreen marked as a
wakeup source, cutting the supplies also raised one attention
interrupt, and every s2idle ended after 3 to 4 seconds with nobody
touching the phone.

Keep the supplies on in system suspend when the device may wake the
system, as edt-ft5x06 does, and skip the matching re-enable and startup
delay on resume. A device that may not wake is powered down as before.
The cost is the controller's sleep current while suspended, which was
not measured.

Loic Poulain posted the same suspend and resume change in 2021 [1],
together with an unconditional device_init_wakeup(); it was not
applied. Here wakeup capability still comes from the "wakeup-source"
property.

[1] https://lore.kernel.org/all/1637085699-1914-1-git-send-email-loic.poulain@linaro.org/

Fixes: 946c8432aab0 ("Input: synaptics-rmi4 - support regulator supplies")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/input/rmi4/rmi_i2c.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/input/rmi4/rmi_i2c.c b/drivers/input/rmi4/rmi_i2c.c
index b0b36ddb2760..b522f2fd73d9 100644
--- a/drivers/input/rmi4/rmi_i2c.c
+++ b/drivers/input/rmi4/rmi_i2c.c
@@ -296,8 +296,9 @@ static int rmi_i2c_suspend(struct device *dev)
 	if (ret)
 		dev_warn(dev, "Failed to resume device: %d\n", ret);
 
-	regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
-			       rmi_i2c->supplies);
+	if (!device_may_wakeup(dev))
+		regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
+				       rmi_i2c->supplies);
 
 	return ret;
 }
@@ -308,12 +309,14 @@ static int rmi_i2c_resume(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
-	ret = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
-				    rmi_i2c->supplies);
-	if (ret)
-		return ret;
+	if (!device_may_wakeup(dev)) {
+		ret = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
+					    rmi_i2c->supplies);
+		if (ret)
+			return ret;
 
-	msleep(rmi_i2c->startup_delay);
+		msleep(rmi_i2c->startup_delay);
+	}
 
 	ret = rmi_driver_resume(rmi_i2c->xport.rmi_dev, true);
 	if (ret)

-- 
2.56.1


