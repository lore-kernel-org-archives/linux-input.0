Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408544;
	b=5XUEJA1dj0S0yhVsgsBHQ3Lg1MEq6FPIb2UeBb80RCgnmjMvPPJc6R6kWgw8bF90wJcO
	 n3GRmc8o6ggusHl5YhSlN5zLcs4QLDua+xqPt6VrwhVTsb6qD/YdXN0LBFYFJXI+d0XRz
	 J2lFU5/vnrzn9F1a7Clyh+iTIdgEMaxrmSVpme0xK3FF/8XrTMBjIrUev6IRhQngk0ZBz
	 LV5hgtkxA4W+jvRsSqdfiQXBKxombLlxaKjHuw3xIPDiYiIT5YwiOCStbMBsoTDLi2rDE
	 1xB20gy9upGOYWFDXlh950tld2Q/FiEyfZ25miNMByvxMeRKMhW49w2dcP9SnVAOlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408544;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MZu/lduO9iJ5oj5BoeI8pJLmpWxUekOQr3bRnGIZ/S8=;
	b=GqLeO7B9GV3AxvG3U+MEcrwM4pTylnri/uc7lB06KvuPK72cWa9CjC6VoHmzjP4ZY9dz
	 xqFWWYOpMFKHZO8wdUM1CJWXXnSh2VQXM3I3m8/ur4sVeh+DsLUx3Ll2RBkkKzkITGXVZ
	 Cn3NgfqRFMqreTEZGs4xFlbbp8uBjQjET3L8HBwtsEKuXr8wE3hzgFJNf+tY+kLLsvWGF
	 30rsVlP76lMx4Z7nchHbqDOjGRgeR59MyiVIqcg0hk9YIj7CFgniQYX3eOg9QLK9SJL2V
	 1amBELQhONe4WlAQW//jPQhVGmWl64AhwQsrVBEHXvuo88OWUd5pzuCQPd6qsUtrEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iEVHtFJW;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E365606A31D;
	Wed, 16 Dec 2026 08:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E365606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iEVHtFJW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Subject:To:From:Reply-To:Cc:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=MZu/lduO9iJ5oj5BoeI8pJLmpWxUekOQr3bRnGIZ/S8=; t=1797408544; x=1798618144; 
	b=iEVHtFJWosAe2w6NyLVyFTTYvP3t4CpuaZ8ynKdVSpRXTx7JIxlUbnA1iz031DzAf8YcrnOfJEQ
	Fu2K+nQPaFhrZv/3TRH8KGjExuSrArzY8bDfS2rF9cGb0odsxqSEGVp8CWJCcAVMxlye2vyGffIz8
	+t2PHBAxNrD1lj5ovOEoTCuqhbdFdOaMGZxXAfUm7QSziouoNC5f3h0ihe6Vc/3+sOcR3NOuPMb8O
	B7RbfbgXy47RC6KioNv/3BiKpk+pBt4V5Ggpx/wivJyS0II/FXyVsvSw6aDqCBQmXpO9x02nt5JDD
	9VeUd1/WRKELazSPM4f2YtusEVal3JbNWKkA==;
From: Andreas Kemnade <andreas@kemnade.info>
To: dmitry.torokhov@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andreas@kemnade.info,
	mkorpershoek@kernel.org,
	clamor95@gmail.com,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: input: touchscreen: tsc2007: allow standard properties
Date: Wed, 16 Dec 2026 09:08:48 +0100
Message-ID: <20261216080848.1381645-1-andreas@kemnade.info>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Standard properties are required to describe the x/y range of measured
values, So allow them.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v2:
- improved commit message

 .../devicetree/bindings/input/touchscreen/ti,tsc2007.yaml    | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml b/Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml
index 5ef38d24d6a97..b8a11631183e1 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml
@@ -9,6 +9,9 @@ title: Texas Instruments tsc2007 touchscreen controller
 maintainers:
   - Frank Li <Frank.Li@nxp.com>
 
+allOf:
+  - $ref: touchscreen.yaml#
+
 properties:
   compatible:
     const: ti,tsc2007
@@ -61,7 +64,7 @@ required:
   - reg
   - ti,x-plate-ohms
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
-- 
2.47.3

