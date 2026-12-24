Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082545;
	b=FF/eN0EyxGjvkM3yMZD6fp9m6nqxRBoLc/AhgMDIywXbHNROHgxelA0Hv0WeJQ6366Er
	 Wb5Mk+J94KYAmVaiquz7Pis5RU6EVo/0tcW97hXjK5VDIkx7Fj5g2CIe1Zikp0aK97dN+
	 JksMltRZfjVaQCfS7NScs4FqMW1PE6ZCQofjJkTIaFLLU3ubpOtlVW9mKWrf9mBDOmWwh
	 Z4T0wKop6N7/0xhbCrArN3wpqvk5LxdHU/D1qTOTldgroU7JC3pL0zuGJSdGB4Qiy6bUT
	 R2fTB2L1thzipAgl2o8koHCr01rDUONIZIXUETM3gfLwLibOB4KQl7VVL1hs9b0bOoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082545;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/jVd7dBuUsn1nagAXhu7CVQf9XjyHIN1Qq8Q+6lP2JQ=;
	b=aXyXf+U8eT94HIovOQ4ycD72AEg7xDQ73sm7kTEyN/xsQ3NsShun97fMkRa5IrDU02cA
	 sI2OHwKEcwpVtoerQJKYI2j80xyBWwNMcklZrYDF9BnWyBNke6cO5UdM94jDCoBxC2nXI
	 1WalDJZgHsMahZBBem6Sn78xnlLW7r9nBRgUrijbGa6Yfx01t9HPBeu0PNnw8FPRl9M+y
	 GmIWdAflgEKMnHxGmvb2FQIy4tjrin7q0b0JyxqQYslgtb36xIySJen2jUl7B0wDQrn0K
	 7z1wXahwRD1RRJhOiJ2/x7ahj4eoUiVtFD6UW2mcd/Y8PunNIQa8mEMDJJfFg03qrYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLKQtdk6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E67606A687;
	Thu, 24 Dec 2026 03:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLKQtdk6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082545;
	b=uWxivuP/kY+O8WXxsNqMJJLzF+yLRuMV+vWdi5xL1hUf0ngX8rvSFGHVXqeIAFYlQIpv
	 bIW/Gi2mFOu0E3Cdb5mzmozCkFpE/QgeVb+kDdqrXIV+UVjRkcADspUpHmFSWlweOvnDL
	 yAsOe2QS9TH2eynQVycAyXEiRuCnz6swb87eA25aUr0XUjcMwQDu12RwpxrRs6q18uvGe
	 mAAW0+heqZDlNhuYuc6keK9y8CXOJGVlGsP4HiqvLbPCT2u284YOMiYhHAG5+ZMwz9uEl
	 MtRnQXI11Qyxdf71zehgVzS8ePmTQ1ILXbfVmwTBbI7t68oq/SSAujlqnhNq96euVng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/jVd7dBuUsn1nagAXhu7CVQf9XjyHIN1Qq8Q+6lP2JQ=;
	b=Ai5HHpPzstMeBibpnYoXR1bMUv5WQ49kKLkqHDxl7oya7VCirgJb1rcpTUTBPd4im3F6
	 KrRVljy3JiObrRXHYlpMoiVgdJebncToNbYtXXFvx63FkTS8opGLFnWv/wVxpNQBmKmd4
	 3jERUiiAcxHWpISnkvrlyY0z/6I4Vi+YpjzQGH9dEDGqKLMq+/bSgnnvO71/GF5XrRZ+P
	 5EhLqhfMdtrFOJp5M4oJWW9Pme1rJSOJyxgMQ6/XqWowUqeQRV2sLNytQNvzSoOD6TRtV
	 rzWn3mT7PjULJaNtOcru9uPAlKtS9s7HJuep0nVjK0hbL+DjSGiES387IiB4TRUyKUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDD211F000DC;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082545;
	bh=/jVd7dBuUsn1nagAXhu7CVQf9XjyHIN1Qq8Q+6lP2JQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HLKQtdk62rAbiug2FkY4+cDPhUkWOKbJiicH9uqiskQOjMCisE1rKFjPZXPNkayZ0
	 MKmqXkzsag1x3k97dT2YrD13ekaShU8ePQUB3a77cCfxcTtW3pR4bDB1fL/T91PBt3
	 w+H8R8LZX3/jcmTGOHCfG5PQoqJBbO3u6apihlu8WnR8JZTQvaa/19K2RGdKzKfcAc
	 m+ZQRv5jBj4hFuTsRl7on9J2VXL6NenAcTEG44PZ4VPCM1p7ifLaDq8Jh9U1Nqwg80
	 WOUVYskirMf+iBFuaW51gO+JZ+6vU3fBvw/Utf1wi4LRRwVZ40v1eH/pnlzEALTalf
	 M/2YXapIsIUvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7FB6D572F8;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:25 +0000
Subject: [PATCH v2 3/3] arm64: dts: qcom: sdm845-oneplus: Mark the
 touchscreen as a wakeup source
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
Message-Id: <20261224-b4-rmi4-wakeup-v2-3-a8e05f66d2ff@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082543; l=1106;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=vYA4X6Er765ulP26zhJ8XymqqvcSRaTOl17go0nl5gg=;
 b=/QVH6vjfqzDMqvzRRtYwunY+brLTbxdg99h79bO/NVb/x7YZLOG9ZCBVOX245FwACt7faiblR
 zNlTpfGc0VCAZw244dSCzY8LuggRsev3XMETK1jvq/flz+h9QO8cYzd
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The touchscreen on the OnePlus 6 and 6T is not marked as a wakeup
source, so its attention interrupt is not armed for wakeup in system
suspend and a touch cannot wake the phone from s2idle. Mark it as one.

This depends on "Input: synaptics-rmi4 - keep supplies on in suspend if
wakeup is enabled": without that change rmi_i2c cuts the touchscreen
supplies in suspend, which raises an attention interrupt and ends every
s2idle within seconds.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
index a42beda06570..45fb58e7d04f 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
@@ -533,6 +533,8 @@ synaptics-rmi4-i2c@20 {
 		vdd-supply = <&vreg_l28a_3p0>;
 		vio-supply = <&ts_1p8_supply>;
 
+		wakeup-source;
+
 		syna,reset-delay-ms = <200>;
 		syna,startup-delay-ms = <200>;
 

-- 
2.56.1


