Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475682;
	b=vp77JEH7MfC9jLI6V2grGg0Tw3ZHdg0ZpduIgxKiL4gGjLlXpWaA4ypTzUF8lkrVhvab
	 a/xv/tZN3NsuNAbb8+BIgIvBb+PJnXdEu/CIk2dYgtJuCvPVylnZ6S9fN5sbwU21zNFTx
	 beeGqwyNtTENpMYJd3sp58ID0R7QZoYXJZXVhW1wkFXbHt0R2QbpzAe/OwTQrhqd9T1Pm
	 Nzh+HjRFmuR9vgJQWSnidUcVPorxhd6xOvtUisw1XdTkqNmVaasjD791/l3I72nRYVPPY
	 5k+Ee/riBj+LO8LbJw6EmJdaHi+bFwci+631maWEgA8IY35ToFtCfK4ZlEu6+UGbv5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475682;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B8wJOfrvRb7DaELEpCpznoLukWi6tAa2Ltpi/ngK+CY=;
	b=BjtD2vZMuyVkGwRbvhpPtasiD69bMHs+I5Z3XFfauWXyR5CnULnYW/NhhQT9VWSf0DAQ
	 zwElrx9JVyYzWkqDyaDseIxGw0h0B/weCNGERSSsgbdZHM8SN+F4Ja9nafyLTO3lSM2+n
	 qSGqzTacpgGvKIwZRKcB/16qaXE6rhBboL65+KsA6UoDiFpvgpLouNvlp+xfOi209riv4
	 maUiCdjpTBEYNm3K9BKWrlJ46AE8oUzfu3dMBsIKORisEcyaBs6M25yHjUSmI6Ie59oSd
	 2maL86FuOHnkOtoNBdbOld4ulpPmRvMNUXH1pd3R18QLrHXubVinuU48dqwhdeFtWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joint-cloud.com;
	spf=none smtp.mailfrom=joint-cloud.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v2MCOb+o;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE1A606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 16:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joint-cloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=joint-cloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v2MCOb+o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798475677; bh=B8wJOfrvRb7DaELEpCpznoLukWi6tAa2Ltpi/ngK+CY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v2MCOb+oSjHE7djNXd3vf0Oi8e3CRpbh9MMDXmGskwuhF5TZrVUZrizI90ZGOZmjN
	 jQ/olMzhnH2R9YCGEDOK6EAFg0H7drB3Yw+2l2YJWKLiSV2nJGvofkkw739jiiIVPH
	 L2lps5qWLLkIilQsfD5KwKz+TrgHVUr0oXrNi+z4=
Received: from asus-fa608fm.lan ([113.74.250.179])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 89A156F9; Tue, 29 Dec 2026 00:34:26 +0800
X-QQ-mid: xmsmtpt1798475666t6s74q8iu
Message-ID: <tencent_8F3E0DFF2F3149C0F201E005BDD2B4CCC305@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25G9yCyJW37WHwlCMvct5LcQ6CCv33QQ+v1M95hyw0PfWqohTYOb3
	 3LQxylPK2v1W72GWaO9TJyDqV3TJF7FYlPvLAGMBoHdNIZHfyU5qW2mQFzGc5lTdkZrHH0AJKwDE
	 c+c1Yqxnx4sS0/tOSCO+MlCUadoyUQ/ZHpqZb5tGuAAkbmgkoji9fuvVNd7gw/CNnX+lnq27NLYA
	 AtUSYsC8oNhAgAzYN93WhGzL8pCj6znK+3nV2xlWWlxpyhNOF4urXp8/9LZ18IE2d2WNUJhl3SzH
	 OZEATdo4MAEdY0NCs+E+YjcLXENMnPC+q5CNabnHfBszvJksYdL8C4gYuzuNRYlZgavibMDUVK/p
	 9QuC3BUhZNT1UPFKLkrDNvfGl+fsltTzD+PRqhYG6HuY0we7qCezJz8/GSLucRP+IhLQ/DowPUCx
	 8vJ18w7oxfUDT9vt2JnbEfbH2sCz7tNz/sRsiGg8476oD1Y8eETs9yFcWJJmy2b16s/UhLjUV/sq
	 SwwsxLYIqURhAK+In14IY+exmFgCVfCmTGxWZzRu8vowa1y/wCwwgMXKotspLf7BNhVlS1i7ML47
	 vNBxdRm7oh/+ea/YUnzyC3fv6X25HQCW5hDo+U6Hnwm3yrCxk4Ez+jbTVqZczqo54IV3jFEt/8pw
	 cREAS04w1iejex/vt8tj8IJguMLsbDLRtKZDLcEEdJEA4i56bvDZ0NklKPq10PBPhRi7QQTg3krx
	 Cmyi2l96/cZUER4l4nfv65P4bO/8cLN0c4aSa2n1FolqXPEED643GrZPDcEGi+1EfuC/zqrEOtWd
	 fC/0PaPP0MIlvc5c5G70aH3g0BUUSrOtegrDoQDFC1/3vilIL51feGK6Lmdqh/hIRNNSZ2rAfaDJ
	 Q7lLAkc+BE7UmsnGI3xLc4keoAiQO1r6mqbDztEx7UaIog5rv6Ho/w5hWl+TGF/2wVQwyyw4/S5a
	 Ij5MChtJQVLLaeWYrPQqkURU9uauF7zpdMYa68PFFTu1AeR7tH8jwaL55130UrRKtPjsyiwpxMVh
	 uVUmX3WhGugIK9vroUEkAzhUqHMJ0DIjZt6VbjynqSkdHNq++cHA7D6gppRhcos+QbdElJop8pbL
	 U+vIkwR7KDy9k/WL6GaWNNsY/5sLCnMZm0qb7d
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Steven Feng <steven@joint-cloud.com>
To: Denis Benato <denis.benato@linux.dev>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: asus: Support single-zone I2C LampArray keyboard backlights
Date: Tue, 29 Dec 2026 00:33:29 +0800
X-OQ-MSGID: <20261228163422.17566-1-steven@joint-cloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <bbb8ce20-8e59-42d8-9ebd-00d8c684ea1d@linux.dev>
References: <tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com> <bbb8ce20-8e59-42d8-9ebd-00d8c684ea1d@linux.dev>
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

Hi Denis,

Thanks for the review, and sorry for the late reply. Because of an
email configuration issue, I didn't see your message until after
I'd sent v2. I should have checked the list archives before rushing
out a revision.

> We have planned a much more robust control interface for asus and
> lamparray, so I kindly ask you to either wait or take part into it,

I agree that LampArray needs a more general solution. On my FA608FM,
I confirmed that once I returned control to the firmware, I could
adjust the brightness via WMI without losing the selected color.

Thanks for the invitation. I'll set this patch aside and wait until
the new ASUS and LampArray control interface is ready.

> This is not a fix [...]

You're right. I shouldn't have used a Fixes tag for 9dc6fdaaa730.

Best regards,
Steven Feng

