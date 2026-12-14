Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.85.9.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257897;
	b=xiyiP8P4eoU2cMWl5XivIP7d1B3acHmiH4+OLSEVpVuO50ilBrQMFQc+di+0WtReXAF6
	 3ZeTVWNCnwDOry5PRFir+GT6tYhj39WTlUINtvAzJytkD8xy8efe5BEyB6OJxF/yB5ecq
	 fk8i31xjSL4jyTq4x0Aeoyq0PlGX/t6sjCnelfUUTu1jq8z6jGCz65Ik1h3BFRLbVKWu0
	 JaMF/FjC8ndiTll7j9WBk+g3Hd1O/exboA8iFem0XGEv5dotyieMuhkdSHC8GDZY+qidV
	 zfgN1rbQCgK/Ut+pcu6c4RKFXojymF8m+nMFoNW0Anec8e4h1qzG3CBxsTkQMSNQPxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257897;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mime-Autoconverted;
	bh=BC65XyT6j2L0AtirVw15tP3bKFZGjJIF6ll5NJ0j2dA=;
	b=zNDy/J1J2p6mob+N9rREZqkvKU5vub9QW/0CXRhvz4rjrAvgt3gQA8t6aqT3dpgwNUEr
	 Utx1QL3prs0p4BDZSnn0qtqXvPjaLUD6gLjLKDRMp8510Ctc9vi2pq9W6+/nHG7tu6oET
	 Gon7+REik8mGAX8i/C/Bb5F0Z78Jhc6zRFmlLESD8ZHjbTIvOpaSGEdYHQG6sFD382NIb
	 VRJmUojyJgZgZhLoTVOW8q1D7knRtdBD25BK5lyWn/iYpainy7nYC0o6KatLMCi5Cv2T6
	 CXIlk1vzXxBZn6YrHU5ivVh3nkjtJZ5tIOI4j1d7KNp97pZKU4G5MzlM5ufmI5GmrZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=irl.hu;
	spf=pass smtp.mailfrom=irl.hu;
	arc=none smtp.remote-ip=95.85.9.111
Received: from irl.hu (irl.hu [95.85.9.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 27F0C606A32E;
	Mon, 14 Dec 2026 14:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F0C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=irl.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=irl.hu
Received: from fedori.lan (51b68ac1.dsl.pool.telekom.hu [::ffff:81.182.138.193])
  (AUTH: PLAIN soyer@irl.hu, SSL: TLS1.3,256bits,ECDHE_RSA_AES_256_GCM_SHA384)
  by irl.hu with ESMTPSA
  id 00000000000A0087.000000006B1FFAA8.0001E921; Mon, 14 Dec 2026 15:18:06 +0100
From: Gergo Koteles <soyer@irl.hu>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
  Rob Herring <robh@kernel.org>,
  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,
  Bjorn Andersson <andersson@kernel.org>,
  Konrad Dybcio <konradybcio@kernel.org>,
  Arnd Bergmann <arnd@arndb.de>, Gergo Koteles <soyer@irl.hu>,
  Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
  phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
Subject: [PATCH v3 RESEND 1/3] dt-bindings: input: Add compatibility for Awinic AW86224
Date: Mon, 14 Dec 2026 15:17:40 +0100
Message-ID: <aa98740cf4564e76a319883fe280ce7ea03376bc.1797256849.git.soyer@irl.hu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797256849.git.soyer@irl.hu>
References: <cover.1797256849.git.soyer@irl.hu>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mime-Autoconverted: from 8bit to 7bit by courier 1.0

Add the AW86224 haptic device to the binding documentation for the
AW86927 and AW86938, as this binding needs the same properties.

They are not compatible though, because the chip identification works
differently compared to the 86927/86938

Signed-off-by: Gergo Koteles <soyer@irl.hu>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
Changes in v3:
 - none

Changes in v2:
 - add only the new element (Krzysztof)

---
 Documentation/devicetree/bindings/input/awinic,aw86927.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/input/awinic,aw86927.yaml b/Documentation/devicetree/bindings/input/awinic,aw86927.yaml
index bd74b81488f6..264c4c8f7a65 100644
--- a/Documentation/devicetree/bindings/input/awinic,aw86927.yaml
+++ b/Documentation/devicetree/bindings/input/awinic,aw86927.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: awinic,aw86927
+      - enum:
+          - awinic,aw86224
+          - awinic,aw86927
       - items:
           - enum:
               - awinic,aw86938
-- 
2.56.1

