Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798239486;
	b=L0VqjKCoFMe7C8Zb9cIyeH001THdZnl8xcWM2ZcHrcR/Tyffhh3Dtzt6U+rQHOBbqDjJ
	 +XjfinnaF8atHeXW1PlkBwu1pRVm2Rnp3dNCiK+lVFkRcNy2lWUPa+Vheu86PA7hHioJ9
	 2Vs53Fp/o/jWPjF7Dw+8l9g7CVR0yzh+pmy+rNgmv7O1toXORwFVDdWtw5ZLjPigHQkIa
	 H99x7WznbzV4vq9h26SyBxj7LxymIxq1G4ZrFc77ZkzJCHUMvL3XXiHNJLOdC/eADqXK4
	 FBjEXddj5b49OIDA29U7auLZ1fvj8ytzfTVJ5Nq8YBD9/K0oQ/jRiJKla12HOyaqxnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239486;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=jfO7DvVyzF9rVMZrJ64oeMLBVz7GRajpB9saywEYjQs=;
	b=3A9ms0HtvwaZvo80/xcRVUT9mTUjZLoHoyWTS45XpYELM0XUZ+0wFTKVhc7rz52M7dSJ
	 A0wYzfF4QAxZg71jb+Rgjt1YGKbZqlT0H3FMUnDFYthkSFKTvlN/twmrDNyaOgcKN7ceq
	 BxmMWpiJA4QFwpegBFleQTZiAR4rq3BPrp5KOh0Tg2x8tFEIIehHqSxw9ppJYNP1z9OUZ
	 YrwUOlBi8fZLKkESvpvMVxRpTOtMw5yEaWr3cFwcbcpdgrQASxyWvsKslPei3aHsu1HD3
	 whDA4+u7PM7Y6FADgLjl2OrN2P6t59ddErOhjNjTZ0xIYygf3vW/Y26+AOWjI7RDulg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=X2QpO8BI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25939606A31A;
	Fri, 25 Dec 2026 22:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25939606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=X2QpO8BI
ARC-Seal: i=1; a=rsa-sha256; t=1798239479; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Seo6lwFXSaj9GPjiiwKjWbR/8cCuz2FdCLe+mNHABeYnEvRJB7lPfeMWXFDTbpBPw39dqda4a+pPYqVBUEEZcL/1cpbzxL2U4W1V9EOqfnDouJ/n4e9Ge6iGuoqTjm5nYuhBVKN9Rwn/eESuOe8bKprfQj+P0or5gzLPpsgzAG0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798239479; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=jfO7DvVyzF9rVMZrJ64oeMLBVz7GRajpB9saywEYjQs=; 
	b=COIAybMx2YMolE1s0FqoFEhmlGAyWDcq7ysXQ0GwEWl/BDifTS/kAqS4goozSWGQLjmDR5wvvo4TpgEw8c7bdqJ7KxY2G4g5lEzke1deMHieD/BfWDccZ5vqeUzZyzX3Oa2r2TF7Wj53bVK4v2rIituL2KyDwuzayyPIRrPCFaw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=X2QpO8BI+FGpOZ2LIUP+cEaigM1lPkagmXS8tFKeE/ibk9rcN4hwcddz8QqbLWW5x5/VBqPYM+wHhWZt3sDF82aLPGAu6xOhlDwF/OQC+awUiJo6+aamapqVUL9gN+LZjwjy9HejDkmjANJ/dVjdl+w9xiqF+ShbGrSQlucIOWQ=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=jfO7DvVyzF9rVMZrJ64oeMLBVz7GRajpB9saywEYjQs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798239478488345.04012630165244;
	Fri, 25 Dec 2026 14:57:58 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Sofia Schneider <sofia@schn.dev>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <brian@bmak.me>
Subject: [PATCH] MAINTAINERS: Add myself as reviewer of the hid-hp driver
Date: Fri, 25 Dec 2026 14:56:02 -0800
Message-ID: <20261225225748.264704-1-brian@bmak.me>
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
X-ZohoMailClient: External

Add myself as a reviewer of the hid-hp driver, as I have already been
reviewing its patches.

Signed-off-by: Brian Mak <brian@bmak.me>
---

Sofia has approved of having me as a reviewer, off the mailing list. I
didn't want to add an Acked-by without her explicit tag on the patch
though.

Thanks,
Brian

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 03abe803b307..2b26855ea49e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11931,6 +11931,7 @@ F:	tools/testing/selftests/hid/
 
 HID HP DRIVER
 M:	Sofia Schneider <sofia@schn.dev>
+R:	Brian Mak <brian@bmak.me>
 L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	drivers/hid/hid-hp.c
-- 
2.47.3

