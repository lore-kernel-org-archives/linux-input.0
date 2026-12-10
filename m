Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897781;
	b=lrkWMujTe378+3xkQK37IkCxQDHgf0qys6iqJmwCYhrrJhd/+baPZz6P6j0zwWXyVuPA
	 pPX8lGJM5ijr1wUj6JW5MKdEZplRS4AiCiyuFk563ovVUEzwNTpkxZ5HQhFQaQHfF0tAu
	 ysAKaz/fWP1z/lg6v6BUvcU8WKZFPHzHFMWUokpTHv09Rgu4q2KGV5C3OpYLsINZX3N0H
	 fEoRHMMqBfMWUfrdYFSkUO+3hsK2R9OEvk5jxgcyPzEgZzVhvuiw8kZe3A3VLEKA3/50X
	 9qOIoTAZ6D7qROo9Uge8NjgS1hagwOP0gr6cp/j5mnnmao03tZe7Ax5YuNv8rOi2FYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897781;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=7jP3t+mAB0g/CdIRmKA4XXU/v6y/y+2Arz0mfmbVPUQ=;
	b=Zz2qeDbjCByBct/tmi/GpmvFbl+p7wp6G81rRuML7rswPFV0kCao5lbwhbLpb3p2s+dV
	 C5ZUiPqkqXTM/1np6UVFFkZ5OnETMU6UqfvVQCymqekYFqB1Lb671PH0eupGm1yJfvQ8T
	 RvqqAx25zLixZfGZgIZIO3KhAL0IHB0EE9MP5sCOw5b/IHQUYobiHpsfu8wLtv8YA2Hx5
	 xHVolSeiJpoHPfqi6UEpZwtYd17+VID5zri+tPh7Jm+ahVK3/JArssiBXGZWK8lNGIwhx
	 HpYUqHv8KDRUpsa4JcFqbcMaKTKYIQdZkrl1cwlFlbep2tSMpCIhpn/15BV553Q6oSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=pkCvtfBQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3616D606A6BF
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 10:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3616D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=pkCvtfBQ
DKIM-Signature: a=rsa-sha256; b=pkCvtfBQB8XErfrnLppO0yejz5VLx9v15plqZdT2XTf8ysZVVWmQHmN9//eOwpohhUF+GadK126quL3gkCNFR97dzIbhP744On45UkXvfXiOpD35LI4Mzl0lQtQXF+C30lfG8bIBAQK90tzTHwrv1ucl/jTL5DXCr6P2WyRbYmCyaz+6nk5uoxfF8tI7KcJIXMG1oIvemexqytKGyjEM/uGWJ/PWUFba21altEc1yQzkTRX86jbLqa1Yg80GOWyXFlhRUzQpz1dRrmwYaypo/gWEMst20OB0nv94AvFIasrUArrMFi71tnMHlE+MLqCxf4gcXkRcP2Fn6zO/pUnzsA==; s=purelymail2; d=purelymail.com; v=1; bh=e5dBii7Uru5x6u07gyu8AX68vlgm4y3mHEbI0oTfq8w=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-input@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 500741295;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 10:15:49 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xbbBk-00000002qJP-0QT2;
	Thu, 10 Dec 2026 11:15:48 +0100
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
In-Reply-To: <20261210091803.GX12361@kernel.org> (Lee Jones's message of "Thu,
	10 Dec 2026 09:18:03 +0000")
References: <20260601083642.908433-1-lee@kernel.org>
	<20260601083642.908433-3-lee@kernel.org>
	<877bhhy1tg.fsf@dell.be.48ers.dk> <20261210091803.GX12361@kernel.org>
Date: Thu, 10 Dec 2026 11:15:47 +0100
Message-ID: <87tsklwiek.fsf@dell.be.48ers.dk>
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

Hi,

 >> What happened to this? I do not see it in linux-6.12.y yet, and without
 >> this USB HID devices sending reports shorter than their report
 >> descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
 >> potential OOB by removing bogus memset()") was backported (in v6.12.114).
 >> 
 >> Same for linux-6.6.y since v6.6.160.

 > How are you looking?  I see it everywhere.

Yes, sorry about the noise - I got confused by the fact that this got
backported before the commit it references in its Fixes tag.

I started looking because I have a HID (-abusing) device that sometimes
sends short reports, and those are now dropped with:

hid-generic 0003:0600:01CA.002D: Event data for report 125 was too short (1023 vs 31)

On Debian 13 (v6.12.121) but NOT on Ubuntu 7.0.0-43 (which is 7.0.14
based).

Any ideas?

-- 
Bye, Peter Korsgaard
