Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128042;
	b=FFOmqJA3txVVYgc5Cdk+rEWaMbcbf638rGlOuo3tat92vPuoZRKF5zAW1nNsQI5tZLBp
	 RlKxTvPNMeAmCDVR37QjAm6ky5O9yOAx/JrOF9/pZt6ztTcc3jaj8xClPkUz94SU/Ry/T
	 jRqAEAXNBf//himgdKPixjUKaNBfu00V4Ch65aMPMt59BdxggEoAHNYlGdK0Yt7Y+BAVB
	 nV2Y9w4MwJg+a46fOPpT5LbbSrmEPLOEX3kv7R2XvsD2N5UzuQzE4cLrLsKCXtl5MxuAc
	 6tkk2Gls14vb9Ftc3PH9f/XgUjUnhsv9qCxt/I9UHbqMX3vRVfr9zjrt2tSv+GFUSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128042;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=H9TWz1tF8sYGOuLSjsCOk64NUXhjzM5Pg63mUTy6hfA=;
	b=A83ZZAV5Lp3OeZ8DLwNGZdK/Kr89bEzH0qhhIlAv3SqGUt0n3hBwbGROyqRYL/KiYkdz
	 WvWUnFn/7NqKJQU4gkVcWcJgpay5FbUDja5VHdwBwgMAKN/qdt7SSVbR7UX7PPJ+BzVQm
	 4B5MsVPt58wwwZk+Uqau0J89Ptw3JMwlg/zmjLNvqU2DbKkQc3bl/q7u4dQkJ3TMUqCM0
	 1JBEN59j5wmrKkfUHulKWVuv/j0i2EVpNVi5lTlEo0lBfMlKAEYadNB+OEBlJyIZnzGiA
	 7A4QCat0bIPXsSGd0zJyHiD/oPPm+OhTIGC2KxFSVVNydGp//Oegi/CQ+5AzeOCfsYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=E6MZGKdp;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B0606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 16:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=E6MZGKdp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798128036; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=H9TWz1tF8sYGOuLSjsCOk64NUXhjzM5Pg63mUTy6hfA=;
	b=E6MZGKdp6VjR4b1wceY6awLSAICOOpP/B85BalPi8mHZqcQtQZCffYDeyW3fOFaJrvWn1Y/Vg9QLuaSO9Itw8+GWbARcHju44BEIFh3/LeQrFrSH8EAwEujYHC2afUW3CXWaHa0MzZYwFQHCtGjZZTY88r0lPspoK2XM8ktjpQg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3780907|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0784483-0.00558216-0.915969;FP=16542601607064645466|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kVRxQ0R_1798128035;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kVRxQ0R_1798128035 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 00:00:36 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Nick Dyer <nick@shmanahar.org>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: atmel_mxt_ts - reject a T5 object that has no message size
Date: Fri, 25 Dec 2026 00:00:35 +0800
Message-ID: <20261224160035.3257269-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <f7d6dcfa3f01144da8b357c9990fe5d6@gmail.com>
References: <20261222084013.895547-1-liuwb@xiaopeng.com> <f7d6dcfa3f01144da8b357c9990fe5d6@gmail.com>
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
Content-Transfer-Encoding: 8bit

Understood, thanks. The CRC and firmware assumptions make this low-value, and the zero-only check is incomplete. I'll drop this patch.
