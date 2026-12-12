Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099812;
	b=WjCHG3AIMST1WZ6qPn4GlqP0xF5DLWk0nX3KwA0867gTpd61VxN+GlmWyrguXpwGJCmA
	 NmvOSPsaZKCg7BqVq+HxlD9jMnjB2TT6JJWrPSZrR8/0GgS9TERP9fuDRWuJnwH+CVIqJ
	 TVyOh1TP2p36vgVOzsTOdV1u4Z6V9Q8RvR1X1GOoh033Cib/vaQ+r1pz0CUKwc3jD58rX
	 NSR5qplJVA0cq4XLn2xfY9h9tND5jEGfx8KLSf2Mnr0EPk8iLnqfNMVuK2UP9bsg3zDLh
	 1dJr0aCBDHgZ8MyTBYeHUO4RJ0CCh9hv/xXGeC2bMXGwhkN5th8RdGKLjaOjnWrv5vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099812;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cn3O43OfveLD3cYZO/+eSXjaH/flVeCbXzYb3dWG/LI=;
	b=2yrquNa8qsv2VWZEEaU5DPnLSxhMw5OpVlakM9M+XmaK+rYc68vrwPnBUS36D5C4+i/F
	 tfmrJgX8oG0m7QxqdrhYosvvR9GVPOSIzR1tkfc2AR0zGA0lwoDuQxCfQoBsRsgcEIMxM
	 dSc6cYgyDLsqxlCMGhmMV15O5+nj7UbzyT1MaF5oyUyLwJxGaqaQQSx/7bg2udqPa+bGR
	 /nT5rR9pb+3RNJFl85wTmsvQXgnvYHaZkHA/c3zDdqnl2VA1xyrL5jgqw/pqe07bb41pv
	 hDhb+OLKFYz0e76sTfdmZWJaHtXZSgh015OyXSZHpzh2jwPQhS9T29ZdIOguCIHnWEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDotncfo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FE0606A31D;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDotncfo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797099812;
	b=OKD0cCoet5VZaIdlwxqiIejN1RzQNARezzNtiP/il8VbvadGltutJ56cXzEptX04gYVZ
	 0OZfyQM2rIdbfFMRjy3W0WCZ8i9ZsiFuhB5+gqcKWYNGNQYtveaoh/vcLPH399k17P8R1
	 l1F1XJLgKuGv7fLoJXrvK1AmQfhHKC4mxtpGMcjb1Bt622mOUj9UWhj+nyljc0hVVK1Fy
	 mJIFWS0wlCZyrajiEG0N4d9e/wQjNwFbWWzv9h1kHj0spkODQ5UcIZZVIsujFWUWAlCrk
	 9hzCw6NH0FNmVyzuDm1VY2ez4E8dMTEDzRdYlNa7jf22cgsM7tNG8qrP2LfidtG810Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099812;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cn3O43OfveLD3cYZO/+eSXjaH/flVeCbXzYb3dWG/LI=;
	b=3L0EFW+r9h3A2Gyax2SQhwervdRyoYNnQpy+6qq++LqdvBpEFJgYHekNBd417kaq7F1m
	 kCkqfm149XPhfwD02y69MBB+bUeTwpzbtAYqqn1dtbekv4pZB2jH+UD/EzK7TGSNq878I
	 d4QW3pzjRfIInqNTocms5YpjU+hd8R+C4CckcS3oq05P1geBYaT6AA0EE+CcP4TsgeMip
	 PQmnxtz2gfbgoy0NefO0KwWZVA6kNxRtnR2XBXJlS5yewI/54QSEHnciTfNZsBnmjwBEY
	 tK0M539qSxCCk3B3COqG7g91eLNIlf7dPErPqxs4x+C6a0KZ2W7ue3EeSqGEu/+g7OQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67A5D1F00936;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099811;
	bh=cn3O43OfveLD3cYZO/+eSXjaH/flVeCbXzYb3dWG/LI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NDotncfooGApc00j4v4hZ+Z6ten51JszfkBCR4pyrkisvooxdyrCmvHkGKXTonadX
	 pRjZYpNfOOEZoktbyAFnGF2V5T7Q09jIqoRRK4gK0v2upSXdKAdv7XCY5FM2eMxFuq
	 9Sy/uQrMZ07E0IEdX4M21cq5YiuUewkKz9rZim6sUXrKQ/e2F2Xue+NOJ8ug8W+OHy
	 tx/lvMFQ+J+fi3KAlPGtmfiTwn8bitD2w9deHQnIvbAJUdIQZ6S04xdY0pFXdSN1O1
	 mjXgYiF1e1/91NEdSIvcJqg+8dntwsG/3Pbd3x+WyZSgFJz7uZgdyiqV48lzQMx+CU
	 2WtDEAGH2yDCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6CA452FF6;
	Sat, 12 Dec 2026 18:23:30 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Subject: [PATCH v2 0/5] Introduce Samsung S6SY761 (Google Pixel 3 XL)
 touchscreen.
Date: Sat, 12 Dec 2026 19:23:16 +0100
Message-Id: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQrCMBBFr1KyNpKktaIr7yFF0nFiIpjITFoqJ
 Xe3rQdw+eD992fBSAFZnKtZEI6BQ4oLmF0lwNv4QBnuCwujTKuNaiRQYvY2g7/lNIBnIMQo28b
 Wtjm42jgtlvGb0IVpC1+7H/PQPxHyWlsNHzgn+mzPo169vyejlkqe3LF1Tiu0vb7QEPs07SG9R
 FdK+QK36i2XzwAAAA==
X-Change-ID: 20261204-crosshatch_touchscreen-64a3a45f32f1
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1731;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=1d0gqRZqRU57wA4KiUNjwQeEkF0fKABSN8pdhRo8a4o=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrHZEfJxWC5Df01rmZR1gDj/8y1vdfupgTybSqZ
 qkwYFFC+fWJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCax2RHwAKCRBzj5cqntfF
 xz5mD/9GcIPoStzdiHT6bRfbvBJWnXZTINmQdg0MneAyTIf3s63pwiVtFJCDkP/TpjSPh11Sv71
 do/DZmJiVz41Ypu7fw0OcWcKVVCDe6Y7oW/pirN8NIph4ZDhNqo6LEUyStwPreU1ndaRrPMW7dw
 mjZpQuoeXk0dnmsxKmCQ2diH5tjj982ggHQqWrWcqse2FGwIGoQGlI1SOLvhm+BWQItnw/6xUkV
 yzY+KX8w+/qemml1pI/XDW/J7mxxaVwpXlXchiZtbc5wil0Zik/LScO/G8qjTLYEKEAULulxe0D
 Gc8ExsLjESgcEP/7OzlSV+mV6uQLLQ57r2MDl++DZe5SaYHNlai0lL+C7t0NF9egL+VrnxPp5+p
 mJ9rLu2ilc9AIrPDufj1HqYgHzW2oktFN7bP0CpzI3hGPjyjwTFx+h/ugbwoYh58aQn6lhrPA9f
 JaZjWnhlFUHXMvqDnU+SJHdgJZcCUW3hk37loMJIZqf1/fsUa/76OaxQXhwQN1LI62KFSDtqBNj
 0oLAGKXUtUbyYGtuTTSrTvy4y1fee2hEtdRNTdQodeztP+AYmQcWsNAVyAHnlnfLp903hT31BZW
 aiGhXq8BxcYCeWK3Q8ug22lfUgzcKAV/fjxXtLhARX5AJRJG4GVF/W0lxZHA9BT7aJsewuKOA5T
 JgGyUebpLwPCrGQ==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com

Includes refactoring of the existing S6SY761 driver to support
reset and mode-switch pins. S6SY761 driver is already used by
the Galaxy S9 (Korea version, sdm845-samsung-starqltechn) and
a few others.

Applied and built on top of sdm845-next-20261120, successfully tested
on the relevant Google Pixel 3 XL (google-crosshatch) device.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
Changes in v2:
- dt-bindings: rephrase mode-switch-gpios description for clarity
- sdm845-google-blueline.dts: drop blueline's touchscreen node included by mistake
- sdm845-google-crosshatch.dts: relocate i2c2 stanza to where it alphabetically belong
- Link to v1: https://patch.msgid.link/20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com

---
Marco Mattiolo (5):
      dt-bindings: input: touchscreen: samsung,s6sy761: Introduce reset and mode-switch GPIOs
      Input: s6sy761 - Add optional reset GPIO support
      Input: s6sy761 - Add mode-switch support
      arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin
      arm64: dts: qcom: sdm845-google-crosshatch: Add touchscreen support

 .../input/touchscreen/samsung,s6sy761.yaml         |  9 +++++++
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 31 ++++++++++++++--------
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     | 22 +++++++++++++++
 drivers/input/touchscreen/s6sy761.c                | 22 +++++++++++++++
 4 files changed, 73 insertions(+), 11 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261204-crosshatch_touchscreen-64a3a45f32f1

Best regards,
--  
Marco Mattiolo <marco.mattiolo@runbox.com>


