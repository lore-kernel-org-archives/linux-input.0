Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507596;
	b=qB8FqBp4r1sh2s+HuaEwzjfpRv2NbXo2ZX3073emj0Q0eQAslBydTcpy13nWRjjBRSuU
	 uhCYZQR30P0EH14jKqjw35ELFYnB9PVWKJFEPe+SaMIGGQMvV5vt3U/2gcNP+lk/RT8WC
	 nAqlA7N4905uTfhSKc9ZzvUEmsEuTwZ6pMW8sAOeHLwioF/FTMZByXReZDOTdwFf02nKs
	 hCPcYykHjTrjSes+V1lNMLtTE95Mws0FfGHgYWpOb0ShMwC1+GZC8C9Y2tAR2cVAoac2n
	 Pntwa6PHfd8dICXSd2og9tQWykxsffnxQDRZF4FhIMfcBKPHAibVMXd8156dPq9ydoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507596;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ygnLR1XxZLJaPfNLMWIBVMoytT/Cb0u68XieyCzEepo=;
	b=Xv2ifYhbZryZsbkSiUnm7qLa8wpYmB5ZvEMnFkExjcjief5YRZb1VcyBrKLdIX9ZnXQD
	 Iib06DF8/ptPyfcwhlORIc2d/LSY73TymXFyZPKGr+SLxXSXID2j/CSbI34N7Rj4FuXiC
	 UwH3WQz8nALpJJ89F+/DGV+fyqUyAjQWuNHZQ2b43Wky0O5ypRokFbsEHOUOwFckAQTQn
	 QzfOwJGG1z7oiS+5UB838Es63WVBLTfPldpWFpGI/kapMUKk99Q1OFzEkTTIldJkZqBxK
	 a1/z9NtUR8EivzlGW07YjEoS/WSwpe2J3QpzQPI2/DHhzbR8RcJyMDevtSwtz3O13UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i54vz23m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86123606A31D;
	Thu, 17 Dec 2026 11:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i54vz23m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04261F00936;
	Thu, 17 Dec 2026 11:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507596;
	bh=ygnLR1XxZLJaPfNLMWIBVMoytT/Cb0u68XieyCzEepo=;
	h=From:Subject:Date:To:Cc;
	b=i54vz23mglWDeaBjQeAGs215yKZAAP9MvWhyFqFfFZlsJyxaDvvRnO/30aOo8ulYe
	 XZVr7+zewwtQPSS7FRDdRTj1S4EebTu4lgEZky7Q0W+NWz6JQhMKqgrKdGzpy2P7Pf
	 6j2nK3MEi56iHLA3Cn7O6RYAVIz9HZLmLDVnD9YoQHzfssbehozP029gzhDQN0PZ2j
	 JSODveW3MUOatvZ93f2C1vRb4trbkC9Eh8Vii0R94QrgomNB1b+azmKbTSYpSXWtkr
	 j3c7o1S1l/x/hRcrSWzoZLkPWMk2tPkxGSgWr/Pl41hvzeMKQWc2pNfnBggy1hhAtO
	 Sj3+l+RuJmBmA==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [PATCH v3 0/3] drm_panel_follower support for RMI4
Date: Thu, 17 Dec 2026 12:39:47 +0100
Message-Id: <20261217-topic-rmi4_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NUQvCIBRG/0r4nEPvhrWe+h8RQ502Y5tLNyvG/
 nu6oKeIXi4c+O45M/LKGeXRYTMjp4LxxvYR8u0GyYb3F4VNHRkBAUZKSvFoByOx60xRDbxXbaV
 t29q7cpjxfa4FIaTkDMX/wSltHqv7dH6zn8RVyTEJ06IxfrTuucYDTbt/OoFigiUVIDWVtWBwt
 N5nt4m30nZdFg9KuQAfIQVS/hJCFO6A8VLoGkhBvwiXZXkBvOa/aSwBAAA=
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
 Shujath Mohd <shujath@outlook.in>, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507590; l=2245;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=T3o6ScjxTAnGsc3odri+rxVoUZ1p+0ec/nwW+7byfv0=;
 b=96BRwOPMDZcDU49tRmeNUk0R95JHLPA+ko2wYEbIXGDPhS3Xc7ORFuxnB3Riig6EjgQfY0nUv
 L2l0tlYJo2VBy1SgzKrZN8ZZKjLNCHW4tPPvtFQj0Lzy2Pi9KkKw66u
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

RMI4 is often implemented on in-cell panels which require tight power
sequencing. The kernel way to approach that is the panel_follower API.

This series adds that in the RMI4 driver and wires it up on a
Snapdragon 845-based Sony Xperia XZ2, also resolving the DT warnings
stemming from the current hack.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v3:
- Fix up some lifetime issues (Sashiko, local LLM)
- Fix kerneldoc warning
- Fix build warning on x86 (intel robot)
- Rebase on next-20261216
- Pick up tags
- Link to v2: https://patch.msgid.link/20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com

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
 drivers/input/rmi4/rmi_i2c.c                       | 212 ++++++++++++++++++---
 4 files changed, 188 insertions(+), 37 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20260911-topic-rmi4_panel_follower-6a83fb0009a6

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

