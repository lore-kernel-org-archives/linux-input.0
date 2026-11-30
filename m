Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997653;
	b=AddLr4C9TvcD68CB3Ut2rGNnaLJLGp56GEPvnm0qodF/vd61re12nzS+3IG7HebXGfGR
	 c7hEdBYUP99PIFc2ri1OvI+pvrZLOU4RCEViJH6elf3vR6fpVuKwWRDMDWMvoj5B5ZuIE
	 cUPL4kSERP30TH/41aB0pQPQzkC3so+PGIXiDw7Ey1LXDnT7Wv7ny1TJLLWlZmqmP5avk
	 1i69OBkiGB6iwJdWT73h3xwbEmyaBLLDbeyiXMm14hbqYJ/lvvkn9lWuN2zog9Se6lEqN
	 h5hFu2rFpgyotEFiHgT4mIBFTs25n/7w4BfcGx60D4mvuyC6sWzhw7bogPljdcDu0sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997653;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=W6kVIOvcQCKIxPeV++baondL3ZcyOOuBwYRwaz1Fj40=;
	b=RpPsdUbIasz8I/e47uEw89wG4UmOBHPC8qonrQ/Z4igPTPBGoQu0qb86XR48n74VV1Od
	 k9WburaZbjm9HRgAe4N9aw8WmyQ85mL8cGL4eSNoCIy9iWWYsdrQNJvIJQOsjpL7fVX7I
	 VBtECs4Z1JKwJvquWdEoDjeDqnHJWmgzBZEgFjogkjor30Yd5XjAzfPMv2ivraXzJaXu9
	 ZHeGwMe0mmEUJH615sZOZTjJxh2x6QGBWX+S3M3aOeZmJPXV09XaeJ/3s8QCUpRXZupTv
	 KswdpQdXmsCsYDh3aHwic9mG03R077cnDlFcdX//+UwLKCNILWPcYkdSsTH1clXouuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK5e8OTo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FD4606A333;
	Mon, 30 Nov 2026 00:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK5e8OTo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997652;
	b=wo36EuILHZ5u5BcVLmm4oers4rX2Jxv39HJc3nk00xf9P92iajhKoUCPjMxf5AmUqlJo
	 RXVRfZW3XKTJC+jLRZhTZd/S0iBvgp/nIr2Hy65xBhxLUgjPWey0UVPO6dqe7NVPSLipw
	 w+vhv0erPVIZGxA0o7OeNEOLnVdexm/Mh6wybG5nxWCPrUSorVMX2DUpu2VhJCsokrbMg
	 cYMDTM0p42VGnGgtsn4cWn/f35dQ36fSBv/tjJ9YO95mW6X5QLZ/RacnyGduD0G1FCyl1
	 aBb8lU/vdcCPobSwvuF4SuZRRnHxuhagdV/7kd2IkxbdOQI6sMgPky2dIcZuklK+7Eg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997652;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=W6kVIOvcQCKIxPeV++baondL3ZcyOOuBwYRwaz1Fj40=;
	b=hlWPcveV28TuDSsBOzM+08+A7MaVdCDrBnUf1zgAnS+OmbRbCU4f4/X2oBAiy0L/ZCLJ
	 CJOZxZz5FMVGiX5raPwSaCaMkgvG6D7NADCetx8Qqx+MkXeVMtf1/5edS15RXqF+ePdvb
	 uu18VVm4KBjXPQF3xWAabXvvc6/sT6ZSE2A0Ogn0Q46eJPB0jqYoXQc85B2KbifRTyZDc
	 gIPCOcd+TC/Z5hFvOvLhr4bUlgEZqfgZPj4aukdFibDufjVmo7nUoNnpAxokNGDvfDSKE
	 n4LCYrkx8GB6FoONckQuWL+3VO9SUFv3iwOIdRgKYh60cLTL/PAuGKdUqIrOhzb7ULw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E72E41F0089C;
	Mon, 30 Nov 2026 00:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997652;
	bh=W6kVIOvcQCKIxPeV++baondL3ZcyOOuBwYRwaz1Fj40=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kK5e8OTo/uzIPIUp+YFmfyJKM2Hlnf49HOapLCh3rqZuSTghRHLX6uyzjtlTJJRAk
	 SgCW13GAiH5K9euBVoM6po3lNJIg/8GsC360+Wv0u+iTvp4L+n0v5ToFUdStqK7EpW
	 tlSdLpm7z1hD+du3QcfbQ5ybezzOsBmNFIXBegQjtzWRITXWwHEfbqEGRMhhwyCPKI
	 aY61GfzVA3n4NPBLlE1I0G6/vkL9ZlqI7sxENJo4LZZge3KOczQaSsf1FgqdiU4gvS
	 VFRUilyZUV4KAfsq9y97BHcoiz7RYVFzNK3Ht4Iyy+tIaTu1uqoP+NR+lhibzJUomR
	 v8DsjotdGT1Yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A7F14E5F6;
	Mon, 30 Nov 2026 00:13:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH v8 0/9] input: Add support for the Qualcomm PMI8998 and
 PM660 haptics
Date: Mon, 30 Nov 2026 01:13:47 +0100
Message-Id: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1gZSKTLjVcSFTWNNQZ1OrAji3
 R11+Rb/b2ASVQyqbIMoi5pOY4LLM+C+HT+C+k6GgoqSPHn88TRgGNR577Bvw6xsyM+S3UOIOiF
 IaYjS6Xpt6+a2/V9f4fl8wb4fOokrTXgAAAA=
X-Change-ID: 20260909-qcom-pmi8998-haptics-c46c81e00fe0
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: David Collins <david.collins@oss.qualcomm.com>, 
 Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, 
 Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4107; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=lv0lO7pekkHUZy//la+EDrE0+XQEo/37HQpQiDD8ywc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/ETQd0yKGaBM9CbzujKVlpMIMY1XHt/jq7q
 cbTZNLxXGSJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xAAKCRBgAj/E00kg
 ctNpEACJXSLw0xSNvB6deRU7cJNrqZdgSofrbjcrKr37DUoEmNeYQtx+Ql7vdidv03Wo9w92vrT
 U7jEh/sGZCmrKB9OXFeq/iCvfSfnLpkXCIqD+tJ9um8JUh8969i9kSP/Drv0T8X4ABQtd4A/Gfo
 FJlLPNDuD9APFWLXOafJ4pEaFyVh+ujv+JtaoFO+HBd1UPTbRA1VCpdighjlZnrpodtv5BPIX6E
 xUQJZzDexaMt22TMESagfbQRLGRq0mDVpeus4jXvady4Vr4xosMXBlO9m6nh5DyiQQks1wmHT17
 7PMw64u7Y7fHUhGSXVAl9PIyo8bNLvtZ46K8Gg4VKzRnhEFyX36O4BozEiaZlWxgVg9NYGRazBk
 UKENonGbQaCEUe0pBYjomkDTQT7kDEEBUvTsgot914/pMAV0TzZpwRfL1yuktWneCIgWuhQZq9b
 VDyOKjtQhGRIoirZDiFJMcu1cK1/42wNbNEHDnUqFLNkWYX/SEKF1TWRyxMn3EzTsmJ7b5Cr7Sx
 313Z3+mnv9VTLdN7oNC84/d3C0NlIwT1Grk9rV0yFGugCh/+3YSxHMvMXwOESCVtn2kobw2sAU0
 N0zm2L38DeCgZH6TcB1UaQZ6GysOHrZaljPi6Kvu0KBJzSdKe1Q7CjxZylA+un7KMJHCoknlleA
 tASZmficbVHpZwA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

The series adds a driver for the haptics module found in the Qualcomm
PMI8998 and PM660 PMICs, used together with SDM845 and SDM660 in phones
such as the OnePlus 6 and 6T, Xiaomi Poco F1, SHIFT6mq and Xiaomi Redmi
Note 7, and enables it on those boards.

The driver supports both linear resonant actuators (LRA) and eccentric
rotating mass (ERM) motors via the input force-feedback framework,
allowing userspace to upload and play FF_RUMBLE, FF_CONSTANT and
FF_PERIODIC (FF_SINE and FF_CUSTOM) effects and modulate drive strength
via FF_GAIN. Rumble, constant and sine effects use the board's
configured play mode (direct or buffer), with the drive voltage scaling
the amplitude of the waveform. A custom effect carries up to eight
samples, matching the module's 8-sample waveform buffer, and is played
in buffer mode.

For LRA actuators, the haptics module measures the resonance while it is
driven. The measured drive period is read back from the hardware and
used to track resonance drift caused by temperature and actuator aging.

The actuator type, play mode, waveform shape, brake pattern, waveform
and sample repeat counts, sample play rate and auto-resonance detection
options are configured from the device tree, matching the vendor driver.

This is not the hardware handled by the qcom-spmi-haptics driver for
PMIH0108 [1]. That one drives the HAP530_HV module of PMIH0108, which has
separate CFG and PTN register blocks, an 8 KB PCM FIFO and a 50 mV VMAX
step. PMI8998 and PM660 have a single register block at 0xc000, an
8-sample waveform buffer, a 116 mV VMAX step and a different
auto-resonance and fault interface; several register offsets even collide
with different meanings. Fenglin Wu confirmed that the new driver is not
meant to cover it [2], so the compatible strings qcom,pmi8998-haptics and
qcom,pm660-haptics are used on their own, without a qcom,spmi-haptics
fallback, and the qcom,spmi-pmic schema is taught to accept either
haptics binding.

This continues Casey Connolly's v7 series from 2022.

[1] https://lore.kernel.org/linux-input/20260828-qcom-spmi-haptics-v7-0-0367b3ac2e1e@oss.qualcomm.com/
[2] https://lore.kernel.org/linux-input/7dc6b68a-db8d-490a-89aa-596d70d2638c@oss.qualcomm.com/

---
Changes in v8:
- Complete rework, no longer memory-less, supports multiple modes, ERM support, etc.
- Link to v7: https://lore.kernel.org/all/20221015172915.1436236-1-caleb@connolly.tech/

---
David Heidelberg (9):
      dt-bindings: input: Add Qualcomm PMI8998 / PM660 haptics
      dt-bindings: mfd: qcom,spmi-pmic: Allow the PMI8998 haptics child node
      Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
      arm64: dts: qcom: pmi8998: Add haptics node
      arm64: dts: qcom: sdm845-oneplus: Enable haptics
      arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable haptics
      arm64: dts: qcom: sdm845-shift-axolotl: Enable haptics
      arm64: dts: qcom: pm660: Add haptics node
      arm64: dts: qcom: sdm660-xiaomi-lavender: Enable haptics

 .../bindings/input/qcom,pmi8998-haptics.yaml       |  256 +++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |    4 +-
 MAINTAINERS                                        |    9 +
 arch/arm64/boot/dts/qcom/pm660.dtsi                |   11 +
 arch/arm64/boot/dts/qcom/pmi8998.dtsi              |   11 +
 .../arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts |   11 +
 .../arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi |   16 +
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts  |   13 +
 .../dts/qcom/sdm845-xiaomi-beryllium-common.dtsi   |   13 +
 drivers/input/misc/Kconfig                         |   13 +
 drivers/input/misc/Makefile                        |    1 +
 drivers/input/misc/qcom-pmi8998-haptics.c          | 2025 ++++++++++++++++++++
 include/dt-bindings/input/qcom,haptics.h           |   46 +
 13 files changed, 2428 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260909-qcom-pmi8998-haptics-c46c81e00fe0

Best regards,
--  
David Heidelberg <david@ixit.cz>


