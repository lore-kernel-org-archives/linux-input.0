Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259942;
	b=cfQMuK9v25qFkJqCBVgm6l6RH8sfz/JaZIlhiE5+r3pTYz7hs+VFDsHmSe2CsNsah8YC
	 nUsXZiULPE+rGzr32xjSfaTURhz+2DuJ+rzc6OAjteIQ0qP19rmgzbGgaYOQv1pQ5MuvL
	 69DC5/TyajEh6kvz4uQtAVXo39GrgKQznsQ9Ov3dIFcGWmkaz/QRH7cdKyK/vSofs6znx
	 dIc/5jJ3/UPko8es79kUoDaDFrdmIytM+FaPZRQTAD1E7YOm0dDbke2yc1ZQDja47ZVGG
	 B0QFvGwsRZCM/Tguw1eyoYijjl32f8Lwm8k/ZWwtuhxqCRsNCLra0YXdlXl5dy1xLig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259942;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=z1CDRJrceVlVi/ZqKEUoncyWlAUbjpTd8Mb6NzhsNU8=;
	b=b94fTZHN6Iuu6HfnA17kjCW+q/JPhzY8HNOPcOUtjx73DnSZ8Ccrdp7KGnSFfvXrqHSN
	 gYIK6uWOUtTfKTRPPLJFHMCF7GMkYG92Qa4EuNM+/5QA8m5bZ59GuzcgGeNjhIwR7ynk9
	 hUwActSmXYq5ktRv/rre5LBehX7qSq/r7bI0AmYkOxiVBQBu+Fm+pVHLP+kBWMAcr0Nks
	 QIvlYiknU5XNLTe41Q57elwA/sUzUK9OuGwnC2IryBHeHkU80Vbgh8CcnZdGAj4FY+nyL
	 MJhRgbyysypccEy7hzghR4Gp0cNpiI0T8meHf9lrj0h9FHWper+j0unF9czDJqx3Hfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZBMfS91P;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=794ReDdL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3BA606AD81;
	Mon, 14 Dec 2026 14:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3BA606AD81
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZBMfS91P;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=794ReDdL
ARC-Seal: i=1; a=rsa-sha256; t=1797259932; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=s3L9FpLZrUbIZNS3CHCZLLwzbtAwx2IRa9Ian3oQpRsRJeCEIegApNNDWYQ3LPgUs4
    6l1b6ExQB7+OS4NF38d097A4nVmnRoYrxwGQ2QnXI14YUaszJocyTc3gBOI9gVKbRKyd
    xJYN/Wn+92+J29VeZ+4p2+nZKfPxUJYviY6cCbuMFcvm7yVCJkYylgQVlobLSEJG20n4
    faHbzwsjbGLwx1O25nZIh4h4vWVSZEtS7Rbhi+KSwuojqb3yZoD+UscosIo7zr82DLXl
    re23TqvmKje7pp9p2+AFb2sLaF8eJfLBb1hFvlXYBdgjrkZjc/H0U0riICjpsyaiX0wR
    KWkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259932;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=z1CDRJrceVlVi/ZqKEUoncyWlAUbjpTd8Mb6NzhsNU8=;
    b=PwtHZXkCDnmIcI+h9wfbRZuoS/l8QykNB5o87rA7P6AWEcwe1wJ1Jsf3jyjIlmyDn9
    +StnH7xvPu7weE3oSuhjb8rkbgxVwpoNN0vHqQjnDmJK81ojrTzToLeLpignuBg7eBQf
    o9zFg3/a/F8ZOFum/pep5TxjRfdj9yCGgnTLVvdsbvIlmk7XuWH4AkbDCWQA731RTAyu
    4+OkHnpxyEPbjfeT/oJ/ub2VbaY51yARBAGEjN3Pt2y1cnTNGRp59sQMqewPdvMGuFHy
    WFUehUqdDxKPrz6Z2heZR3x0ogGFcREiySCt7Ue8A6JieTsa7Zjjyt8WBJLuCBYaQqj3
    ybmQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259932;
    s=strato-dkim-0002; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=z1CDRJrceVlVi/ZqKEUoncyWlAUbjpTd8Mb6NzhsNU8=;
    b=ZBMfS91PrCxwj2Ny5+94mhY9O7Bk9Nsa68I10yBgjkO5+rF7h1rwuBv1RNW73Cyhqr
    5JJnfxOqwiEun+8JfXrBYB2583oitAQzVByRtDlXqz0NUGfLtLnMA6CX8z29vvQ+lWpe
    M051YBykJrLk9PQPyuIWphBa/PSHpNGh0X16ljVCPBBmnf8PcLVHjDxiUeuo7aDYUAJH
    GEbd18LlloC7StwJOOsjM0UKv05bGufuWXnRe5T8j0ND5oiZJekrWYHWGWP66918gD5R
    pOkpCVqLi5uZR++hVwVlxUtw8uJ8aBPhDBStuUO22wYVWe854yXpqUr9kH+iH3hjJdB5
    0jFA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797259932;
    s=strato-dkim-0003; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=z1CDRJrceVlVi/ZqKEUoncyWlAUbjpTd8Mb6NzhsNU8=;
    b=794ReDdLK1/9sjKsB84tiPWAdZ5m/19l4TViYvVNwtbPkx2GC6rIkEIlgSd3VVAqmK
    /eWzqw2lklcy79hyVZDw==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV91KLjBa47ZlsRjeCgMjo/lM7i3mRhdRA=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2BEEqCPy8
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 14 Dec 2026 15:52:12 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v4 1/3] dt-bindings: touchscreen: trivial-touch: Add hx83102d
Date: Mon, 14 Dec 2026 15:52:05 +0100
Message-ID: <20261214145207.7626-2-henri@ommer.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145207.7626-1-henri@ommer.net>
References: <20261214145207.7626-1-henri@ommer.net>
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
Content-Type: text/plain; charset="us-ascii"

Adds the Himax hx83102d touchscreen chip compatible string. It is mostly
software-compatible with the hx83112b but needs its own compatible to
verify the model ID.

Signed-off-by: Henri Ommer <henri@ommer.net>
---
 .../devicetree/bindings/input/touchscreen/trivial-touch.yaml    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
index 6316a8d32f39..8d3acb19ae5e 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
@@ -18,6 +18,8 @@ properties:
       - azoteq,iqs525
       # Himax hx83100a touchscreen controller
       - himax,hx83100a
+      # Himax hx83102d touchscreen controller
+      - himax,hx83102d
       # Himax hx83112b touchscreen controller
       - himax,hx83112b
       # Hynitron cstxxx series touchscreen controller
-- 
2.56.1

