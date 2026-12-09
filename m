Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835720;
	b=ufwhpTHzeyxPZNThBES3yzxJjNV928qC5uezuVs1IymFSd7YJTPHcJeP8AvqqktcG6SG
	 g3rIEWKhrKNd7hkNXLBA13RtCXyQ2myVaITlVbeQwzB9hXG7qRIQRiCPPM15t8YnRLMwo
	 6PHPia9gPafxzS0j7TvdtuUkEF846Ca9etY7H35ZHoDPzA6myZ1WXmU7Wmqi91ikeK1u7
	 h29B3tav//3H63GJb3Ty9XahJcpFQzFbeYaAtpTTfPJ4o7x6C0guYIYbN/JL7rf0pEMZm
	 Q3Y7lvhqy6qeoWnaTflEe9oywSC3bthdpK1N0dOfjV5gYTLb6a0MzYqQClW5Z/8EGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835720;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e+Eh4H+vIBtIWod9Oqje+Z23jgnDgAlxDeuLSsdLnM0=;
	b=Q30xnu2Bug38hXkpjrRKGGBo/18K2dEuijPI/UJyf4zvyMeMww1xyeZ0vOdbTA+Gzte/
	 xnW0ML4I253NwbMhAXTY/0P3290YLfXvFQovTSi5ifv9nJWnlVXhYjA1p+L8btAsKhR5W
	 MSruVIeFvzL/tL5tLm5QlfUOr0kkmKUnZHFKuLq5dt19HCbQhxi1umTLhH/JQ5akK8TJ9
	 q7+Aiytw2xIzh0VBJj7l9vCG3J6EIfb36trWXhtu7mjaJXxwBNaLuyqTnOG5uglAbu3rx
	 P0sQCZH377tb8u0V43vDDCBeW/9Je0rOSAanVxC10KOH+LKhkeTwpuZ7DKitXhp5ZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXeIG27W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF91B606A32D;
	Wed,  9 Dec 2026 17:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXeIG27W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADFCB1F0092B;
	Wed,  9 Dec 2026 17:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835720;
	bh=e+Eh4H+vIBtIWod9Oqje+Z23jgnDgAlxDeuLSsdLnM0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WXeIG27WlHLgKZAOUuBouKCOnzrzVZnEt0KHMV70xeNaezy3Ykb2RR2A1bUm17oiK
	 QYtrXcG0SL1/Cebuhb9yRtFL/Ds8c/4aWqzVquPBxXc6OCBmopt9dQ90DnpqJ1RSoA
	 4mJhMEk8Evr9QKvNnd1mz/Su8cJFtGTwJUsEVY19GkuN91xaUHsJyNNBdYr9bvxn4E
	 DdfQDLsGI6ncfTJP7n//qtoWZ/OgvqbIKFpCPs+YrzO76lW2rdtO3q5B3o/oo/e4GV
	 QTf0zAFgvLvJDIuJAiygyW47oZeP+AeNh7jkd0LDPbjRnRVQbdZudtA0GGkHqFQRJN
	 0J4itO+8vWczg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 09 Dec 2026 18:01:46 +0100
Subject: [PATCH v2 1/3] dt-bindings: input: syna,rmi4: Allow 'panel'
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
Message-Id: <20261209-topic-rmi4_panel_follower-v2-1-726a9bfd2041@oss.qualcomm.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796835709; l=1065;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=0pQK3+DrQkyfUUCqako+Ijn3q/YZGyIbv+5/UbbpCMQ=;
 b=xNPhSn3gCC2WZfw1sLC5chBsKbmQndOX1wPThwA90tlvvIdlIpcy9//6u8yhVJGH2rq61O0ad
 GY1ZJJsI/VfC9AjYEklpqUZk9l5qFmxN0kEUd4UoydBGHVU80hqrGXA
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Many RMI4 implementations are present in in-cell panels where the
precise power seqeuencing is paramount to both the display and the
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

