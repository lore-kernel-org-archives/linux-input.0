Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507601;
	b=qlgWdCnWj9wqQOW2SgC1rSOFzq7eHtfhpaceAapIo5GX+a7sA2RNneE9lY4UTzWWbEbJ
	 SWMGQM6j/0ss3ffcqZOzG/plWLFQL5b+ciEJ88/5W48R0OGH1lJ8CBC09TJPbu2pnTEO/
	 +S4XSLdC5VGl9WesNW4cmUBRaQY/XzfyTKxBo26FCSGvd/4nEKucp2fajTL4NeBSxDB7q
	 7ZQR3bOQdDRhukljm//MywEprE1VvW2MTh5MNr+hfPYVtS016F7eoMVErESBjuwKtpXL1
	 V0uNSv7xl0+r5ozCM4PTLE17DoZNlTD4S6dJEZHMpa1I8E+Cu1SQCuVzurfVieHTi9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507601;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XoDm956iWUVoUePS3nMKoLKqMRz0Uq3M3hAaFfb8Qqc=;
	b=lalWF+tWHuyqIXTgNTAGnm5mcpS9/i2pZlRcMz0SrojIxLtyn7x7BgsGkvtUNjnaHdAG
	 JlVBv5GkyuUbFWbvhDsufH9C2ceRT+awHadPBbCUed2DQmSszMiq4urN0itJVD/0v63q+
	 7eLJAKJwFxY1a9OkrgDP6sN5rkeyKrDp52C9RGhmqRSmwuMAc3sDPWR5cn7gJfjMdZTto
	 bQhDDp2f3QSGtziQLgw5bsyLqg4Lbp9S1WVdXxfCFPeM9glJe7A1kI7RAsNoqxm6QXp1Z
	 On6qiUhK9f+9oV3wcm8HiidlkbSvXXpYH4KL5i55mv7QLPPdgpinAH6SrQky2IQTj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiKeVnMU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E22F606A329;
	Thu, 17 Dec 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiKeVnMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00041F01564;
	Thu, 17 Dec 2026 11:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507601;
	bh=XoDm956iWUVoUePS3nMKoLKqMRz0Uq3M3hAaFfb8Qqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aiKeVnMU5sSRFUNe0qDRuvMTekN3z06/0WpGnoN+2031+rhyKQaLtGpEJIyS215SK
	 C6Wgi2W1hnSYNW9J0b5fcDfV1R97YU383WVaYmhz5lTDjk/kdaFHIq0Qtxya855o+U
	 bOjA4nekCbG7/y9lp9cZuF1LJNlfJXkJtAiLTmleTNTBnqFwgi+PGyYn7aoe9fHYIP
	 Dg4e2e3qxL1OJi1oq3o7Ii1QSDl18sc+/0P+v0uIkUkBaogDgjVqwONzh61rmwRYV1
	 zk8SCH1unZ6J5adwn9Vq/3/iafq1TWMXJT3hf10REQ8Qie/5ul9rNu0zvhHzJn32E1
	 VD3ZWu+Do9BTQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 17 Dec 2026 12:39:48 +0100
Subject: [PATCH v3 1/3] dt-bindings: input: syna,rmi4: Allow 'panel'
 property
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
Message-Id: <20261217-topic-rmi4_panel_follower-v3-1-8e5d1067ebdd@oss.qualcomm.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507590; l=1064;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=dC1B+mFG03oeZ+CMOrq8MvpaLYW3MaiBfK1gyDmqfyo=;
 b=bxfgRhnip62EH9iAADx6nmBgW67nYpCvXV+5VdvIGTA/3ZUljnpYW4vNXGCyrYio7PBRkEq08
 RyvBu7t13HhB/nzxma4PB5yY29YQO1mauHSyzGrLt5XM56Nu8LqGAS6
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Many RMI4 implementations are present in in-cell panels where the
precise power sequencing is paramount to both the display and the
touch parts to function properly.

Allow binding to a panel node, which is expected to handle that.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/input/syna,rmi4.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/syna,rmi4.yaml b/Documentation/devicetree/bindings/input/syna,rmi4.yaml
index fb4804ac3544..08a1786d3c8a 100644
--- a/Documentation/devicetree/bindings/input/syna,rmi4.yaml
+++ b/Documentation/devicetree/bindings/input/syna,rmi4.yaml
@@ -57,6 +57,10 @@ properties:
   vdd-supply: true
   vio-supply: true
 
+  panel:
+    description: Reference to the panel this touchscreen follows for power sequencing.
+    $ref: /schemas/types.yaml#/definitions/phandle
+
   rmi4-f01@1:
     type: object
     additionalProperties: false

-- 
2.56.1

