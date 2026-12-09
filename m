Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835731;
	b=DVXcFRkm0GVC9CLn+WgG/bH65u+Kw2umvLn9lfGpyiVOhyMgZqebPQC9xDsgvvKmAfsB
	 AZC0WXVHsobUVznl/eqxnD6O/DTNcEh49BBfQRVwPEywL+li6m/f6yYuuo4EJbzOixuN8
	 XOypNjuPBh/pwUtXktYPH5h9HtFW2oyomzgCHVq22q49BBtyC92G5OrHBG3oIYkCC0u/C
	 I/598cOpDR3Vg+7fBYU5SQmppyAeoWbOtynf0ESY2+ybv5PRnOTLAvmJt4Zald73rnOVU
	 8d4LvUx6GvrTRZh3wXfcBCvMLw5AliX5J2Sdq9N1Bfl1LItmCkx/2t7HgWrmo8SYZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835731;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QNpcBKTQM4dkSOWFBtidBxY0YW3vcyu+paRmEYDp8m8=;
	b=CbUmvwSrgQMOCeF0QqL+dCT0/c6kguUziUveLI9LpXO5ndZ9ZNwhUB2g0wkN1PFWZ4d+
	 oJ7efMT/RaZFVioqu3dV8bmQ0SRsVabdKzLi4K9S2zi4e3Iy45PCcsLq7DBDrAJS4S1Qw
	 GQqO7lIhj7kVY9PbhqfOd5rP9ziPifC8Z7qr9sgRAw+iTtmU7SokkeJKAi1HpAEw5+Xqv
	 s25uqjajQXhgBl9vXyH6GSlxd5001OFq/vBzzrnbwYcFkFLDH31yRP6MrS/pqQ4vM/1or
	 TVNbD+Fz2Grb8ttCyfbmn50O+6N/kOAtXL5p+XxYvUFo3WNO2IMKkSuI3+JfHj91nXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffcfw9SC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B4C606A330;
	Wed,  9 Dec 2026 17:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffcfw9SC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F481F00A07;
	Wed,  9 Dec 2026 17:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835731;
	bh=QNpcBKTQM4dkSOWFBtidBxY0YW3vcyu+paRmEYDp8m8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ffcfw9SCqEsqdphV9Ik3o1yeNq8oVz+mJVbc0JuR964GWzLdj4j2RbvJmnbLGhanW
	 8KAAOoKh0Hoi0WFkTQKNg8ileDa55jv52Qzh9YtA1nOAscFWA5BgSkJtw/u3FMUmrW
	 lV6JMbEE6IrXdyAT6IteU5dAc499SPMzIBGeKxqbN8bafAC2JDYNaGfs4Z/pjlTjDi
	 QbOQboBPhR1dvS8Am7aA5i0eHKr5vZQDBL3n09raWGhtY4NQ3Eg5KVvJMCkfVj0eRh
	 APRQW6zH8GQu8CVrOvI9waAc1H2Aww7wXwv8uT0yQ/wE2Iq6E3kjQfMb8MAVsu9IvK
	 0SwBEGPcv6zyA==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 09 Dec 2026 18:01:48 +0100
Subject: [PATCH v2 3/3] arm64: dts: qcom: sdm845-tama: Declare touchscreen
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
Message-Id: <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796835709; l=1410;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=129SDkrjQ0cbr98Dt8ZP1AVgqGYLduAhnhxbtEnliU4=;
 b=pDwcfKNFcynOlFGVo+kSAbQmwePe/NXputYvvrmbSetkO+FYu7ld3xXGHmEj+adW6DUycCblr
 vucsmSPmCxxDntAVe1wAkF+swRzk43lhc5uxCTnQKUB/M/HlpeLxSHP
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Currently, the touchscreen relies on the idiosyncracies of Linux and
fw_devlink, wired up via a totally fake supply reference to keep the
driver probe order in check.

Resolve that properly by declaring the touchscreen as a panel follower
of the in-cell display panel.

Fixes: 3ab8216de2fa ("arm64: dts: qcom: sdm845-tama: Add Synaptics Touchscreen")
Tested-by: Shujath Mohd <shujath@outlook.in>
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

