Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757507;
	b=hT0sqr83Q/RrFt2wqYpQQ1+PXR0OhXo0PNbNlr4x06r8yVDvn2Yy4y4jDzJXTDbgI4Ov
	 I667QRhMlSmX/a6a0lt2WrTn2o6F6FaGXcu73IGLonVbUJU04G/uFkZ3GLjlgWse1qbv7
	 vxD5kH8OYSneoFRnv08Nxfb4q5Xv73pPLxv73BKJPKIrjj3mOdkf5FCu8JU/9rYSeB3De
	 PHJf5r1veJVQRL9Fgi7R0slZ8uPqPBB7Y+ub7TvUsVPtddCcgVQlEKg9/pC/AlfcYsbkd
	 FpqxaWEA/6yUBcJwbSnT+uS5TRlL6q/tTdbFA8v4EGl1WHWQuNE/DdrgDaMP+mdWYMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U5Pt1XO82fZDzsJFYpCPndalRbyOAq5VDsQfOiWsCS8=;
	b=IaSzfaVUo2IF6fTc6fic415xiKDXMhKrYakrja/KxL1itlBWZITmXoT8BD+Y7uh35gR0
	 j/xtJJRS1MF4zvIJRUMmXpmoZph6gs85wbUsyZM/fAkyymZOxL3n1DSKqr5/sGytkfC46
	 ZfcWReYFJIpLvqQPFJ2PACmNnSuz3ESHOyM79IDIIa6O8wD0U7yHZcACSOTN54u9Jh2Rr
	 17VfhLyad82BcY2V7Xci3J62ljDNEKHjKyWmaIUu+2juFdRhoIBUPbhFoYgj94NgzCJti
	 ttYfdkK7bmCJI0nrwIoR6tnzOCMXlwdMcS3ZASpRm3Va4iZH9RjQDWTBqOeCsrnaOBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTxibmwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E318606A33D;
	Sun, 20 Dec 2026 09:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTxibmwl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757507;
	b=g0bk7uYNZDY8qvQt1rwe3cBDdYETzJ1ogPYDbn0F3wuOOd++/taeI2pBsv/yjUBxu1th
	 iFXVumpe29985BD3ifkOZQoUh2UPJ/yJB//zb6ALQQnmW1jWuRRKK91A3yzVF92y4885i
	 T7WnaVbslqsvjku9/QnYIkWMzjm7jO5zdv1fdrxWa4OqKqjyox/QATfocGN/zoEXlIQbi
	 WPM44fM3P7NMJeEYFtXmMVZp8XkdRwYKaxn2cAx+A+GGx2E319dxDN0YT7PGX39RQ1nMn
	 6flag4e1QCWIyIspuQggiZHNxZuo3KGf11aC3koqs63Up/M3n3LtA6s0+ACjRw4HUFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U5Pt1XO82fZDzsJFYpCPndalRbyOAq5VDsQfOiWsCS8=;
	b=jlmrjtv8zFIHmAbygiDYV6onzWp8D/fMoX2td/EWTabiEogtXcTHdjQOj9NuTWeJR7HD
	 PyE7WOXkfmUkGdbIv3LGnQjDpJ6Zwrg673YdrFta/GjZ2uglwl6zk1LSt7geDDruf8Wz6
	 hL5Ujt6MPelLushuAaL+XmuPDhKfA7saYfNmjd0Ez6qDWqSkRu3vMKc8GC9acePo0CiMg
	 C71pOddBU+6U1b4k1CNVMyqnb5RWKD7u+wzjcKYH7nfN6pM++D/xvO9NGZb4uhPUiQDbb
	 RvKncsb1iHH63trtKuy3VtEXczmg4VANRcB4dz/MlNe8/SCwHBlxGOfBDGC4IhYggRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 144981F000DB;
	Sun, 20 Dec 2026 09:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757507;
	bh=U5Pt1XO82fZDzsJFYpCPndalRbyOAq5VDsQfOiWsCS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NTxibmwlEcLVeOAKYbSYVZvGaJSJbWWP50bdGpzn1BP00izMr4lm+LYCdrofKsb19
	 C7RdR5KpQ3LrwPSdu4c8QopvHL5BkWfSJ+LMQwozyYComqt4HNQmS8Y4Ql52A7q50v
	 nEzWCsbXiM58LtXSkp/E/Kadwb96vffDmDAI3jnXIW1rBZL5J44vhxx6CdjWVK2mrP
	 1UhQO9yMw3MSeJvpMdr2RTDSKurVd/fvoS+ZVlMnQLEa8w0iclVZJ+LEzhUKwgdj5s
	 YN2wyxRU7DYbxyuqGNBtE2ZCFdqTVAbIVSvZQKwvRf13mspjMr0lw0SIdEwnAktqlP
	 IVThhO7Vq1bOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9265555BEB;
	Sun, 20 Dec 2026 09:05:05 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:04 +0000
Subject: [PATCH v3 1/2] dt-bindings: input: cypress,tm2-touchkey: add
 cypress,zeroflte-touchkey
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
Message-Id: <20261220-input-tm2-touchkey-zeroflte-v3-1-bffffa0a47f3@gmail.com>
References: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
In-Reply-To: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
To: conor+dt@kernel.org, stephan@gerhold.net, krzk+dt@kernel.org, 
 robh@kernel.org, dmitry.torokhov@gmail.com
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757504; l=1099;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=KcKIuj6bsh851iYrVwGfBpLDo5RzKY+pvy2Ggbgzb/4=;
 b=3yOEqRKpzva3/NqaVBzciVHR3jAB/e5IUqPkMqkg5aSKjmuaby1hkt3ry/Cv0Qvmu8roR95Qa
 p4PVUcxNGtxDQDyYxmIxhFKx9aU3jlYqJ6tqWQ+kljnIWy63+S7Gare
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The Samsung Galaxy S6 (zeroflte) uses a Cypress capacitive touchkey
controller on I2C with the same register 0x03 status address and power
sequencing as TM2, but with a two-bit-per-key press/release event format
and without the TM2 I2C LED command interface.

Add the "cypress,zeroflte-touchkey" compatible string.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml b/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
index 52dca8b..949a134 100644
--- a/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
+++ b/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
@@ -23,6 +23,7 @@ properties:
       - cypress,tm2-touchkey
       - cypress,midas-touchkey
       - cypress,aries-touchkey
+      - cypress,zeroflte-touchkey
       - coreriver,tc360-touchkey
 
   reg:

-- 
2.56.1


