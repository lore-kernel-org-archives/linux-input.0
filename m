Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507613;
	b=iJzdjGCOAFssGrLc/h+JpiDaRAj074gxK88FHaQTzJNO19IDFWi9mWAuYs1CHWUE/4z2
	 Mm3oDNM5J4HEpLunO8Ayxi0/ryxdMskO59mpcNZqoQUmLqbXBxmezrj/IHH40fwk75Urt
	 ZDZp89tlGj5Yb4IVdYF0efNEBq7FL9d6tA0lw06M3N2n3UdvaDrfVVthxqAnHxKBwiUyJ
	 ojZHSVY/ZxwJ3y0x6cI4oosvBxHskfDplAm2W9MufUq0AY3OlopUpmSC414WPP8aOxLay
	 L7+h4xxE66m1sU1hXewIvBBsQgM1uZrmfIiqyoDbzQun6e2Ih2A/T651Q8lCtMivAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507613;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dLDBl2tkwQs4/GQZzEEDFDHcCiVhiWF27kcKAQjIGOE=;
	b=Yp970AuZ493q297di9WmtTchRYjGuFpWs9JUY9r2XNDMlc2aEm5ykQKkTD8P54vAavaM
	 cUuxa9I/J1OlKEHHhaC84ENpJohKPEmfyDNVLOR172Qb109vuPchw69F22zIf3Xull2LP
	 574AOpQnc0zB9rqjYk39c0WjvFbjWyC1lVoBQ/07Cr+cq+985bQvjCeYOqWntO+TOupR6
	 173e8BQHSCBtJW4AGGZPNGnRlQGj3HO1qVvLJe7hXcUI2hX0TWtfjPleIyBPRhM1EJUcc
	 HA8C/SaGKMK0AG1ZUA8hxzuV5mx5BUJd/PX+9X+UGCLdAVo6NJMbkyoNMYVq8QnPSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR0NxIRF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162DC606A682;
	Thu, 17 Dec 2026 11:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR0NxIRF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2904A1F01577;
	Thu, 17 Dec 2026 11:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507612;
	bh=dLDBl2tkwQs4/GQZzEEDFDHcCiVhiWF27kcKAQjIGOE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MR0NxIRFw6C/3jwiU7MOkZ9R5dcruB+liEA6D3uuxrZfn2qHzSz/fK/kOEA8Bnfja
	 w5IxSpd1scW9hhadOSKYZyXNoZbL0mSlVg+/ngmjzv+bvLAbW7zelFuoiVIKTfnHhm
	 cYoE6016S12aJ4ZIDCSzyJKnw7Xh+BEY8S7Kg1YIcxZ0C7K/JTvJC6RyFkEGYxiQTp
	 N8NjnIdYMxc/zonGh6d6zC0jWZYq/485Hj9lz+U3iPdJcuwvWUIdhm4gx3F/I8vv+V
	 CuMiSLVr4L4BQcQ3MyKQw1RBpkbIozw1n7Pdst/JxaxMRDcSZyZoP/a/HTzZDxSW9C
	 HezARbT6YYwJw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 17 Dec 2026 12:39:50 +0100
Subject: [PATCH v3 3/3] arm64: dts: qcom: sdm845-tama: Declare touchscreen
 as a panel follower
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
Message-Id: <20261217-topic-rmi4_panel_follower-v3-3-8e5d1067ebdd@oss.qualcomm.com>
References: <20261217-topic-rmi4_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com>
In-Reply-To: <20261217-topic-rmi4_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507590; l=1463;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=N6/HNmuhZplRy6ZB5q2ZdkbMvclL0eklmw+pcZy99Wg=;
 b=Y64tqyMeS8VekVQ8vU3yEayDV5H5V/Xr/e8Hjfd9gPEPn1TgSH3R7YzDoWy09GdjM03iHidrc
 f1H8MeQEQa8DgXFVGhGNmTvIMEsze0DBIbCMHqapgIJi3wn1FMcc972
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Currently, the touchscreen relies on the idiosyncrasies of Linux and
fw_devlink, wired up via a totally fake supply reference to keep the
driver probe order in check.

Resolve that properly by declaring the touchscreen as a panel follower
of the in-cell display panel.

Fixes: 3ab8216de2fa ("arm64: dts: qcom: sdm845-tama: Add Synaptics Touchscreen")
Tested-by: Shujath Mohd <shujath@outlook.in>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi b/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi
index f13ed815c318..678727326c6d 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi
@@ -443,12 +443,8 @@ touchscreen: touchscreen@2c {
 
 		interrupts-extended = <&tlmm 125 IRQ_TYPE_EDGE_FALLING>;
 		vdd-supply = <&vreg_l14a_1p8>;
-		/*
-		 * This is a blatant abuse of OF, but the panel driver *needs*
-		 * to probe first, as the power/gpio switching needs to be precisely
-		 * timed in order for both the display and touch panel to function properly.
-		 */
-		incell-supply = <&panel>;
+
+		panel = <&panel>;
 
 		syna,reset-delay-ms = <220>;
 		syna,startup-delay-ms = <1000>;

-- 
2.56.1

