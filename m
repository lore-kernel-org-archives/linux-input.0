Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647164;
	b=kcKXGMbjgFVE1cHqVm2INGCGCmPbbNcgo83f1ZhtPCx4KNcPXtfTqjXa6NaCGNPyIcyc
	 kQmWoRVxHDpQL+jlAyneDzaoBRu0jKPKYsuCH1pZrLc6cv3a7KUQyA4RhYFGJzRUyT2Ty
	 fKdbv7MhM4jXScmKszOkCQBdznbBWc6oNikSO+F08bt0kwhev+tYfVNbVOwXOE0eRW4z6
	 LJsN33pen0+r5xyQ3xw5Je4f5i8W9WOtNn0pIMVvVjxGjRto/iUrPlENj4w2aEzQStXGS
	 cIroHFFGEJtG2PLv8IxQr8n9F95I5kscgXMPOy6k1ytZhGc/XU6g27VsfpASujo3A9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647164;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UUmn287tYn0vYyWDWWi65JkxCMJS4yHI6w7nADOeSpI=;
	b=4Z/s7mYpYl3zJNRdszVpGAYRrXRGgHLTItNyLb8YcWh3vy6dG12LPmm37p+BVnGJBrMp
	 AjINTHqUgqqYSxp+TvSvdCm2P4vwhqXy7DJoHNeWo+RP03Z0L62J/GJ0VVZmZlMydJSNY
	 sL/5YQhkqTqAD784ECSy31Q2TvqgcGy1RujeahBvSokmt9a1lV505MAgPhS/PDXxeWeyw
	 U7ZdNK8k9Eu3TVJ3lRxPCQSNo636EfLl9IpTUal7Qxo/IukF30+yB0dmBS6X5EI4LQ0pA
	 eyxxIi7cWFFekoAM/Mek0+YjPFasEVrdqru46kMD/wkrOyro2s/2UqSZW41ocWnjpzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbWS9USB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03F9606A32D;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbWS9USB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647164;
	b=E5/sua4oSWJxNPL8TgQ4l4QXu+E+Wa2I0Q9zFcwee/sskj6PdsTwRlRFwKM/tCnvyT/o
	 Ln6He1x0MyIvnIpttSQQE1XyXNQWyZOE1snlB48an6QRclkUX7gG4iaSFxsp89NlqhzjZ
	 P2oNlXbZX3ss/y5Sn4zj1UtS+21cBYCtgkQI88Jo2I1Hq9Wj/drMXiGeLvqlz5bJAtOJj
	 hQA+57ukgMqa4NUbChXz1Pk+cXAGhiYZGf1iFYfYTzu9PKFVmgDeX0CxP8+gdvbCNV07A
	 tCXhJGc3cr0Efzlk5IJbdiuMtV0kKNAq6X5LyxlhY5PX4s2F3wZM2y11elTRAd5itAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647164;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UUmn287tYn0vYyWDWWi65JkxCMJS4yHI6w7nADOeSpI=;
	b=xJDLSY+CLAGwZuUjIldtjXVPngWwnhmtsLnG3eyN7bn9tW9uIWVbcxtE9Pe7tQKrh1sF
	 Q0wX7afUhVCfR+kVPBIaBdf3V3tQgCzLLSfEklSyutptnAJ5xmO4Pav5SpPJqFvWYILi3
	 OUU9Sy7X/6NGAguh5xiuHzdHq5ki6ucCW4KQ2lQIi8Y4MpWtLY844RbPLWmGzmIhmphbg
	 1KibEXEixZk7sbi4PyYNVvA53OUrxWnzfAzoab3YWz8n8SzlbnQ7mMdtoyoSQu7FmLQhG
	 IrYBQ0zbYRrpzKPK3nuFqq4oZ7TpWTtzZ9+H4C/MvUNUicESBZkxin1NyQCMaqrlf/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0ABB51F00A07;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647164;
	bh=UUmn287tYn0vYyWDWWi65JkxCMJS4yHI6w7nADOeSpI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lbWS9USBx3zq4i8sJEkWak+guOsz97mjl6zmSLePoi6gNRAnwoOGzj2G2QLUscgzU
	 eVHRu4Qr9Zmk4cDFJj7b6kz5A5Q8Du3ifFPb8InJUP/JywiJeSVXNuPiSraNZPCEII
	 NPdSNe+7ZEylGXOAg8DrK3Xx/pSAio/zGXqyl4Oyy9c2ywg+0rE5nFIikT8lLgL54Q
	 iCgmCaLYindzK35+qK1p2tJ7AqMusFqKH0WRbMX/LmxAqDfKmq6Xf68itvOR7ECEYD
	 vU4bfY8hu/q0ILcCdNPD1HjUCMLKgfsZEoD/Nq9Y0PLDbG9kYRecPx+i8yAH5reahk
	 tx3WgBKGjhASA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C1E850CEF;
	Mon,  7 Dec 2026 12:39:23 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:21 +0100
Subject: [PATCH v8 01/10] units: Add MICROVOLT_PER_MILLIVOLT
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
Message-Id: <20261207-axp192-v8-1-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
In-Reply-To: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=857;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=rCeYLUROjo1O1bOUBBp+3+TEaWBx4QrLR/3Se/p+8FM=;
 b=pXNKX5DvNUcDKUT6gKhzjA+B4kM2X9cJf5uPlMKZZTZjm0QfcqYxKVb38gCjb1XaXrDE5QpmN
 j+zvgz2SvLtDcfta5xjxKUJaaUaSjMpF+SN+8CVG7Nq5GnP2QMYSqdd
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com
Content-Transfer-Encoding: 8bit

From: Molnár Máté <r4nd3l8888@gmail.com>

Add a multiplier for converting millivolts to microvolts, next to the
existing power and energy multipliers. IIO voltage channels report
millivolts while the power supply class works in microvolts, so drivers
bridging the two keep open-coding the factor of 1000.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 include/linux/units.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/units.h b/include/linux/units.h
index c6d789886..bdb8d1545 100644
--- a/include/linux/units.h
+++ b/include/linux/units.h
@@ -57,6 +57,8 @@
 #define MICROWATT_PER_MILLIWATT	1000UL
 #define MICROWATT_PER_WATT	1000000UL
 
+#define MICROVOLT_PER_MILLIVOLT	1000UL
+
 #define MICROJOULE_PER_JOULE	1000000UL
 #define NANOJOULE_PER_JOULE	1000000000UL
 

-- 
2.43.0


