Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132581;
	b=wlSFOwAGvNTb4fZOY2NPCN5fePsAM3JykDfPaVN8Lk0L8WZ6TdR+guW+IyLtrImqHpf2
	 u7ST6ChKBN97vwM2U8cQ7WnzRqm2SIErKFiAcXSvbYasGC485+Nlay1Ytt3OEls9/ve9C
	 OiVwlcXrCIClgneB0QpCDinTnqiu5mU8uhdZCpBxepTQ3FlUbCZuyLKYXiuWF8K/395Oo
	 rTeifiTmVSRVYh/vJOEA7p9Bv3fsc2eDQjrRMRXdzAZVXDJwRlWCvn/FY+KBVpOdavJaR
	 Fu/v4p/VFbBBXykaSTmfSkUaMa1+KvX7vyZnQqzUOAiDNl70I/G/0sTo3rhUBIQLbrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jsUl+ucnwvO/Vn4gP1A58Obbb9fgTXK65e8mbtL6e48=;
	b=I5THKha4RUgEzu6ThLccjSy2atOJoSaux8D9pFJuHuEsHF41lo7uPLVufqXnD2e+sLaV
	 SyhBzsRf0p7WhkTgNwgDsfwlbdutAoPqBI8JrPGx6njOlRPlHfHB9hlBBXrjLB7f8DT1Q
	 PdOz7IIIQZO4b/LUurc5Ud7H6y1rIlDJspt5oR3/9tyXn5OVeHlW2sCOtCxYIfBItdp/3
	 FTb65piAgobA8BoXTXgAg9hs3xqLcqIPLPocPLMEGgC+3zp9AuYAIymW5yKSadDeTqAng
	 3n5OBVNTSfd65UyLbn6gIZNMKl3U8kFcNyWi2RUGgX0OJaiUJLN94NF8yhk13lvR/dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L1Wt8/oi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC517606A680;
	Thu, 24 Dec 2026 17:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1Wt8/oi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798132581;
	b=ooUocQArIYmHL8SIyqHHVEqfoigQd+03rgbpAzKyyEhQXMEIYsnDe++/Heq2E4IcKmtF
	 t6FCaUHq+RDtbTvUN49ZRveahjAIs6AzV2rWvRoaYATgKXrvy9qik7oAfO1cceLImWTfu
	 yUp0YjNohX6fqlOwJb8tM4Nz1h5oG+7kWC8ZTtT3r/p96YrONkbZJ90LawoNTH7oZgEA4
	 caXH5ID7LHTWzGbOtTxfLpfG8O5OGFyfEB0dGv89nbbceK1R4S3R2SHqxAJ2/cV38Au+q
	 GjiV3+Y7y+z2EbJajHzhfmOjCDkpZTCkldXZdZ+dMhvM4XCfI9l1JEiG76em8fEeBRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132581;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jsUl+ucnwvO/Vn4gP1A58Obbb9fgTXK65e8mbtL6e48=;
	b=OSCxTWEVr+0HidNhSu4p79p8Tb6iwDOraQtXtqXyrBuETUW1mLcM/kTdnBNT+YMO2HoV
	 gWJ6OxHszrQCF7980qRTkTGZUoQEL9nmJp4TSWCc31tk0quI5DSJcKCjI3h2P/VuZOmwc
	 9z/MVPS5tmHIvLMmVkvdZo46fNEhw/cJrXfrBk4f3ip72tUj7lCiRMhu1CKIa9yvJX1kI
	 UzNPUo8uqpDmEXaSaS4h5UVysrduRpQdzaAO14gPPAEJP9pWSxDBS444Zcfekt0HHmH0M
	 H8YR+d90kUAckGBi3N2GnWb4oF2eir4bslKKgFdjo9aioUXD9Du8mfzkpL1gf62t1xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32EA81F000DD;
	Thu, 24 Dec 2026 17:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132581;
	bh=jsUl+ucnwvO/Vn4gP1A58Obbb9fgTXK65e8mbtL6e48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L1Wt8/oicxG91xuCxOzHNju30SjRT0MO5hsEA2gElmLPvMzucLi0pTJqjQH0D89Zv
	 EfnD8l7sWOeXpdlN1yVfwxJi+jCBM4RcnTJQ1wkWwr4Rta+MZt07YI5y2uQgAxqVc2
	 dlrtm4KrC660fT3j4cN88EzWxHrFf9dL0WSGQYdLKBbZqPCms4FzyyCSQU5UgU1bH0
	 b9bCBtBRW7EAUkCSs57sWb8cVmR3yzZuXbkibf2GgSSWZ5sqFnBiIew53oumwlSuKz
	 /ccmHL1QVhfs1V4zDWn7vB+vbkBgwDuNkdR1RqxRfN9s7nlRdK8dJTdfyT3rEg8zhk
	 lwAsqzgExJFOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B66DB57632;
	Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 18:16:17 +0100
Subject: [PATCH v2 3/5] dt-bindings: input: samsung,s6sy761: Add ST
 FTS1BA90A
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
Message-Id: <20261224-b4-s6sy761-fts1ba90a-v2-3-f6aa24a08f4d@dxdmail.cc>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
In-Reply-To: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, 
 Lukas Timmermann <foss@timmermann.space>, 
 Nizat Mikayilli <nacht@dxdmail.cc>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798132576; l=1420;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=bgeM4Q6SqlD9eaTAuFzFombLfR4ZlApIqP+VcBCrnAc=;
 b=S9kt1ehjV5otFjlGwlWkPTfqli1T5jyT/lDYvHgWs+zdJokJlVjDxtcjZ6EsJzTe93fZT7bRM
 WxbF/VmfkIqATNPmPxtPAbGHnlMmRM8bg98Gtg1KfuOZcVZ/26QebaE
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The ST FTS1BA90A in the Samsung Galaxy Tab S9 Wi-Fi runs firmware that
speaks the S6SY761 protocol rather than the ones of st,stmfts and
st,stmfts5, and it has the same supplies as the S6SY761. Its event size
and some commands differ, so there is no fallback compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
index 1ffd17af3c53..92d071852d71 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/input/touchscreen/samsung,s6sy761.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Samsung S6SY761 touchscreen controller
+title: Samsung S6SY761 and ST FTS1BA90A touchscreen controllers
 
 maintainers:
   - Andi Shyti <andi.shyti@kernel.org>
@@ -14,7 +14,9 @@ allOf:
 
 properties:
   compatible:
-    const: samsung,s6sy761
+    enum:
+      - samsung,s6sy761
+      - st,fts1ba90a
 
   reg:
     maxItems: 1

-- 
2.56.1


