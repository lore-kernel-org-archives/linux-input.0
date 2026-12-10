Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925858;
	b=ZT4GKkLtWQbRToTWw/WCQJb5XLLFrgjwWxULox2mzUznkuwSXeF7b0fkNhZInjUUFiRG
	 AdsVnMO9pW8M+Dzh6x2BJwGFfMPKA0RY4qUkUZDWJVTQj1upM/y6vT/2UJwhL1DB0sOVg
	 +UxJN78YlBy/fkd18c+EsUGJ1Fc2OjoAIDrt4sjb2Ak7xt0mllRuSOiH7tvWtqaFjcZJq
	 DbGj9w9OINET2td3LyPPAL6pXQzEvt9NScP2lfvCARC1MyReXS9Iq7xnFf8igDt+mp0Cw
	 6alxFW/t1CLAz95yhHURzXKMm1CDFBCNhbbtjC6sdQEpZYhN+di1LXj5E6502oQzCfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925858;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=bLOTX+igTcwLZI/1gDDGcEXLn5yG7lthKglK25qGW4w=;
	b=HgDBOohsdBhHJwitrVEBZCDGfz3zfacYKzO+WDqeEKNb65kIGyM4cXZge6CUnwAbHJOp
	 xd0qOxjufX46g8reE7CJ9RJuEe8Fh01w8CbJpFuZ/qEMy8g1RpCwGDZit8Nh1fIp/E3An
	 Wj5cVonsdkOeMT4oMtSOXwnrGx8hIUskZVMZkpRZUtrMkGevDWr30sc0cY9MdVaucHAkJ
	 EC3v6KrLhyW5ewq+JsNLAWj0gSPz2i9BtKfB4LYurZ92BUrHx8YaO4MCn6y84ExprmDxe
	 QvKeQCDTGGcwI3Y+lQntc14s54ClpOsW/dvUp8TA45s6S0iXXNCJLP8ZxNlKzZS/kAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=NLpdyq9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5894F606A32F;
	Thu, 10 Dec 2026 18:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5894F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=NLpdyq9J
ARC-Seal: i=1; a=rsa-sha256; t=1796925827; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=XiGFxKvB6B59BqJ75hLPLYaj4WGPC5ubgwp56c043wDTvwiW9n7wSC7BVNw+KdXda0afWSq2+D9Ml66lRKil6PrZRg5pl2jgg8HgtFjC/TIFKyFv5tgm9VKvlelmT/2UVfka1+Y5Uv54a2phuFpK8UKx0/2Ecs8YVLnj0xqsLwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925827; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bLOTX+igTcwLZI/1gDDGcEXLn5yG7lthKglK25qGW4w=; 
	b=m4UBuWGCTDuyQc3pb0Lx2e4ShLqdkNhauOAMMg+EOnccR8b8FhzmK4z7bkUf7Vu2a60uoPacP62s1I6uBJ+hUykBia6K+OpwYH7NLrgJGdIXXAEd1cPd/Wrca6Se+aflUYeXptishRhgnm0+7VfoddO7FTtMgK3+ZUnQquw0tio=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=NLpdyq9Jae233lLtqm7RK2zCWuP8kLVHFLVW4RemuW/kSiM1A98kk9i0xi4PLn+yeJYm+clz3pWoykCZdTDeS0BJOK9WvtJ9XJ5GkN7mJYOCtpQDaOum7xuOzCudPZ8+WhPcIDmUY+D8d01XkymWyxCeikTnUzd7sn793FZgMkwY4AvufNUVz+G/9XvDHUQVVIK2wyCG2KgGt9+U+yuBcLa7QtDQjazmFVTCoORLIz5ah/By3x45GrviMYCpyexK2EMRnVT1WnF+ZhdCWRr7A0xE7/lktkTY8acz1SjstTRiun1QBctSVqIOyi0y8O/XWf1oKLazFLH95pZCbs9NfA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=bLOTX+igTcwLZI/1gDDGcEXLn5yG7lthKglK25qGW4w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925819983782.3592771508862;
	Thu, 10 Dec 2026 10:03:39 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:11 +0800
Subject: [PATCH v8 01/15] Input: Destroy force feedback device in
 input_free_device()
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
Message-Id: <20261211-hid-haptic-kmod-v8-1-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The Fixes: commit calls input_ff_destroy() synchronously from
__input_unregister_device(), so that ff->destroy() and the resources it
releases are always torn down while the parent driver is still bound.

The other teardown path, input_free_device() for an input device that
never got registered, still destroys the FF device from
input_dev_release() when the last reference is dropped. That can happen
after the driver has been unbound, while a concurrent iterator still
holds a reference or under a CONFIG_DEBUG_KOBJECT_RELEASE build, making
it prone to use-after-free.

Destroy the FF device early in input_free_device() so that the teardown
is synchronous in both paths. As input_ff_destroy() clears dev->ff, the
later call from input_dev_release() remains a harmless no-op.

Fixes: 2ae35f090d02 ("Input: destroy force-feedback device on input unregistration")
Cc: stable@vger.kernel.org
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- New patch in the series to address Sashiko's concern
  - https://sashiko.dev/#/patchset/20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe?part=6
---
 drivers/input/input.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/input.c b/drivers/input/input.c
index 4e732519d057..f1c4ad2370fc 100644
--- a/drivers/input/input.c
+++ b/drivers/input/input.c
@@ -2079,6 +2079,8 @@ EXPORT_SYMBOL(devm_input_allocate_device);
 void input_free_device(struct input_dev *dev)
 {
 	if (dev) {
+		input_ff_destroy(dev);
+
 		if (dev->devres_managed)
 			WARN_ON(devres_destroy(dev->dev.parent,
 						devm_input_device_release,

-- 
2.55.0

