Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891499;
	b=bM2WKPEcqFs3HVnBlKLkn84xbKNiIqgCIJdM5ecPGTl5fU6jmcn4yFpooW1jVhSUi5Uw
	 sjxklcDVKHFmrJCHogXkn2XzrQ9QMGZwLx3n7uePyCFKiwTnwq8WzPItHScSSODY8+VsV
	 amI66bIklAFQ9Gj/romoJVAYiw1e+feP53NauxfLUI+pVFYjgniwcRZ4gRJhtED44mYLK
	 qFZosBn/7r4cW+zwgcblI73RBMMqgpc2V0KS8dd5KYJpw/JXpH5qyA2fgU8isWRjZVgYF
	 6Gz5GYS1LIVVhrLU0xN22Gr268kv/uEkHh8E2Fyze+GsigVex2YozjegUHRepTIYcVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891499;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=RH36KhHc9qSjPs++bgCtKUH6bUBtOiprhlTi/0TYeF0=;
	b=bLBXzcKoWxf9Vv60+peukfOLpOAltxhJTX+sQr7zSsazFvuD9WCVn4UkDTa1ORX7NYZr
	 vsTSN4wRuYhabcphe2MNyP+Rj5FNkWy4m7eQbIa2dF7lPqAhKB/amhQGcYj148aduhK98
	 f6NxwEvhqBsLanHD6OYtKTucKRLcgOxtH4sGlqLLhE3uSW/JDWCt7Har7Kk31ffV97c+3
	 LorSfWMGOYtNKhWY4SkGp9mSWoA67IDYl9QPOJY9Nx4ZVeZ4u5QXJm9vJMbDnAluM1CBV
	 ZMn5CVWhwiEdGsId5d8k0+/OH+4/2PTyr2/ByO4WBPKoBwecnLYo6WyachrJz6+aUqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=x1ztbRVk;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675B8606A32D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 08:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=x1ztbRVk
DKIM-Signature: a=rsa-sha256; b=x1ztbRVk8p3md8h6/L2F4NHqwkoBKuj8Rx9NJeKP0Ha8+GbNIERxNSM+dn9nMf7YkTku7aRjbHfGJHQl0RcUNO7MTLaH99tFMcRalH+p1ogTbRC7LNfzzV90fQWAyDCu1Zrih55kQYhEgMJevCezYs/LaGuttKJ59Ga0I9j1p5HBGUVJKttkgGmRnkHwO7exI12iwEpdVGJ5m1ySAoOOvm6KLGfVGalUlKpvLRuP+Juds9Er6JVSD1I343T1J6GmP8rj1mqZ6mSPBFQ/ljouaE9yMj7KMzzn85jvnEHTyLlFNY4kewjT/oS3BFAATywGHpog5a1h8yLShKKXPSGKZw==; s=purelymail2; d=purelymail.com; v=1; bh=f+VWjPC3eyzVse3QdihbXu/92XRQe/PMBEypdwrbVMs=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-input@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1007661824;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 08:31:08 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xbZYR-00000002icK-14oS;
	Thu, 10 Dec 2026 09:31:07 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Lee Jones <lee@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>,  Benjamin Tissoires
 <bentiss@kernel.org>,  Filipe =?utf-8?Q?La=C3=ADns?= <lains@riseup.net>,
  Bastien Nocera
 <hadess@hadess.net>,  Ping Cheng <ping.cheng@wacom.com>,  Jason Gerecke
 <jason.gerecke@wacom.com>,  Viresh Kumar <vireshk@kernel.org>,  Johan
 Hovold <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>,  Sasha Levin
 <sashal@kernel.org>,  "Mario Limonciello (AMD)" <superm1@kernel.org>,
  Kwok Kin Ming <kenkinming2002@gmail.com>,  linux-input@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-usb@vger.kernel.org,
  greybus-dev@lists.linaro.org,  linux-staging@lists.linux.dev,
  bpf@vger.kernel.org,  stable@vger.kernel.org,  Jiri Kosina
 <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
In-Reply-To: <20260601083642.908433-3-lee@kernel.org> (Lee Jones's message of
	"Mon, 1 Jun 2026 09:36:11 +0100")
References: <20260601083642.908433-1-lee@kernel.org>
	<20260601083642.908433-3-lee@kernel.org>
Date: Thu, 10 Dec 2026 09:31:07 +0100
Message-ID: <877bhhy1tg.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Lee" == Lee Jones <lee@kernel.org> writes:

 > From: Benjamin Tissoires <bentiss@kernel.org>
 > [ Upstream commit 206342541fc887ae919774a43942dc883161fece ]

 > hid_input_report() is used in too many places to have a commit that
 > doesn't cross subsystem borders. Instead of changing the API, introduce
 > a new one when things matters in the transport layers:
 > - usbhid
 > - i2chid

 > This effectively revert to the old behavior for those two transport
 > layers.

 > Fixes: 0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing
 > bogus memset()")
 > Cc: stable@vger.kernel.org
 > Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
 > Signed-off-by: Jiri Kosina <jkosina@suse.com>
 > Signed-off-by: Sasha Levin <sashal@kernel.org>
 > (cherry picked from commit 301338b8edadc67a42b1c86add975091e66768d9)
 > Signed-off-by: Lee Jones <lee@kernel.org>

What happened to this? I do not see it in linux-6.12.y yet, and without
this USB HID devices sending reports shorter than their report
descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
potential OOB by removing bogus memset()") was backported (in v6.12.114).

Same for linux-6.6.y since v6.6.160.

-- 
Bye, Peter Korsgaard
