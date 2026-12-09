Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835715;
	b=4PgcKI3jdDwb4OjpIEg0CfOak23OdGljH57uYVC/1qgDs6abuGuELBku1sCZIPg1AXsm
	 somJFS8x6pQ4SYpNkNLuu8VlNpWMosC7MOHh/jN4yaLlInYEThFy/xLpK1VZgFWl6yUzq
	 pDEzE1C2xHUqLU0WTu1gUzbkhxjL2cDOwsqQ3wYA9p62xJRPKbJ6CEVXkMtYembLCknWW
	 mOYHdD1KB+lYhdYOeO3xqyHTKeskMAA3+Kp+PFlC/U7AnYKLdGjzigR/NLqc6qR4PR9Wv
	 gWxKBxGHVczS0uRxDQXKAeq8PzEC2isZEmzQlv/2IgBj36XTOZEk8qM6BZZ2W8xpVNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835715;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FrbckLE6HMxo+HodwZTMjgX+4EPYnWdvEvMICYjoIIM=;
	b=o5QGWLQs/eI+nCzED4n4egq1mxPC0mtECfeUhG87JbShToStcpBUOSAvP69pbZCSMM45
	 MAlSFWCfgMnBQYA3OtRvOghhGePvI/IkaiSQBIcvmD97sGZqJB6obD6ZAMw2nqLUSFb6V
	 gJWhsMSjo9pYBz/3lKZCnqHUDxFrNNTaDpV5iBRc5DRHra3MDbYRObGSzd0nrAZl8aD6r
	 ROoRlXN+gjsig4CG3KSzzPSRqK0Us9d80vKWRvs086Tsk2nnoswOzKt8DY/CWfxj3e8ib
	 avTUqJ5zF1odvXN16aBXnNrejMiW/oys2Nx2q6GNn9z52KPnH/VrA57bXGDecdWjcPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah1yhm3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BAE606A32D;
	Wed,  9 Dec 2026 17:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah1yhm3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72F31F0092B;
	Wed,  9 Dec 2026 17:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835715;
	bh=FrbckLE6HMxo+HodwZTMjgX+4EPYnWdvEvMICYjoIIM=;
	h=From:Subject:Date:To:Cc;
	b=ah1yhm3ZCZFdhr1C4ZCAScRFM3zV9KzYwbI3MAfd9B7I8tePoJ8rqSgCmqlOMAgkB
	 XBMUGxee1DFU124NKRP0b+w8zfDNiRMu4deN6yeucK5r+bxJ3fQkzwinu4OJMx0RTl
	 vZtNyE2HpUjU4M7ZaW8md7DAZY4IwaRJPnyuXFcBZNPLa6dyBQrpZoUg8CJ94GcQaS
	 kQNgJZPtabJX81mOPT+Gowck7KqWxI8eBFsCIEWoaHy0YZWaAdqUD/eoyfuh0mpMke
	 ArBlzhzPc5GB+xspM68EU6/PYgkUVJBW0jWK1uRGQgW9RbOjALTNK7o9X1H5xPw1x+
	 YakMUKF255A/A==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [PATCH v2 0/3] drm_panel_follower support for RMI4
Date: Wed, 09 Dec 2026 18:01:45 +0100
Message-Id: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42N0Q6CIBiFX8VxHQ6oseyq92jOAf7k31AI1GrOd
 w/tBbo527edc76FJIgIiVyKhUSYMaEfMohDQUynhjtQbDMTwYRkFed09AENjT2emqAGcI31zvk
 XRCrV+Wg1Y6xSkuR9iGDxvX/f6h+nST/AjNvh1ugwjT5+dvnMt94/nplTRg3XwlhuWi3F1adUP
 ifljO/7Mgep13X9AkOWOWPbAAAA
X-Change-ID: 20260911-topic-rmi4_panel_follower-6a83fb0009a6
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
 Vincent Huang <vincent.huang@tw.synaptics.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shujath Mohd <shujath@outlook.in>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796835709; l=1955;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=Hl/tr57G+3mq0sb+V6GtiMXTqQlu+mS47ZUOeGz3h9E=;
 b=nCx6LMzTvC4vHDSVLDLzkWbrAAEglmqtEZiQQiz8vMEQi91i0HbyEVKxQOOjg9cKzHPvYrmjF
 kB04O9SiUdABXGrQVFGFWpo//g8TgbUeYNmI+OiLhCEdD+iS9YlFvcp
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

RMI4 is often implemented on in-cell panels which require tight power
seqeuncing. The kernel way to approach that is the panel_follower API.

This series adds that in the RMI4 driver and wires it up on a
Snapdragon 845-based Sony Xperia XZ2, also resolving the DT warnings
stemming from the current hack.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Prevent a concurrent userspace access to an unpowered device
  (Sashiko)
- Pick up tags
- Drop Assisted-by (deprecated)
- Rebase atop next-20261208 (nop)
- Link to v1: https://patch.msgid.link/20260911-topic-rmi4_panel_follower-v1-0-c1b2cf1cdb62@oss.qualcomm.com

To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Matthias Schiffer <matthias.schiffer@ew.tq-group.com>
To: Vincent Huang <vincent.huang@tw.synaptics.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org

---
Konrad Dybcio (3):
      dt-bindings: input: syna,rmi4: Allow 'panel' property
      Input: synaptics-rmi4: Support drm_panel_follower
      arm64: dts: qcom: sdm845-tama: Declare touchscreen as a panel follower

 .../devicetree/bindings/input/syna,rmi4.yaml       |   4 +
 .../boot/dts/qcom/sdm845-sony-xperia-tama.dtsi     |   8 +-
 drivers/input/rmi4/Kconfig                         |   1 +
 drivers/input/rmi4/rmi_i2c.c                       | 170 ++++++++++++++++++---
 4 files changed, 153 insertions(+), 30 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20260911-topic-rmi4_panel_follower-6a83fb0009a6

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

