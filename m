Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191235;
	b=SapiX3G9+0n5h395Yf5ijMK49kZ+BVxwuiYry8RJaLc8FOBv5ccNrlRwemq+7j5SJ7Dn
	 Re5ova88ToHEp9yaT5GAz77hL0V5Gw5avdt49Ttzuna+ZSVqXCsBEh0hJv5o5uJLGu/H0
	 lOJWHioTOEz2kHE7aIR3Xc21TgiY8QqTDrYPBatIopXrUzeVIKHDBofnMDBZXE1Hixdpe
	 hJ2uSVjEWsvFHJkCzcq66ieGU+lGZqZAk1YIivazISBpX6kShgp2QolzAVmVnyvcOK+6Q
	 ragIp4aBcjgngJ0CYW/6P4BQMqtHH4O3lKt1z5oC7W0F9YB5SDrZYZLLTKmkwfeS7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191235;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GRaypkt/iBoEJJXMooakbsz0j0f+zFG/0MXWuf/bMXs=;
	b=ixFb8pXcRLGAq7iRgRqBcVvcZIZrQuGYNPVUJY4jPx2p7n1RTQzQrrARf6zYMoQEwMcb
	 /z6kbQICUkruDZuCZ5eKdAFAwmu65FoYbSut+LZFvmmAxUZ9BsKKBUNWkmwk7hgz8Qmzu
	 EDwWpdW+W9DV340wh6DDXkoXlrsuJ1M9OyEkb/Ior169fuWlhHRdQg8cmtr81MAjEKfCt
	 d4RUeyE3/gPC9zG/nJmpP2HSLDX/MyAlDD7BImD8SmmkCFfH7/W5R7qXiERYa3Vz+gUAU
	 48hpB/3kRHQveTJc2pwPeCJxk7GUMmsAJn++b06wuBNtr6ULcjFSpZGkIojOAduLvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=lUDW0AVi;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A3B606A32C
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 09:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A3B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=lUDW0AVi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798191234; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GRaypkt/iBoEJJXMooakbsz0j0f+zFG/0MXWuf/bMXs=;
 b=lUDW0AViIC4lY8Kdao//RdHzUEqsh+tJPVyt0X/0nn3qzfT6nO198vctB3oo1YSJIk5WF
 9xPYcdjimZ+X3bD6lyleteu17++FakAlq4F8t5ygb17WeP+v6fkT2zbWgUH2M0+NeabGRbl
 L81hEy1AI8NJf9wPcugiWQPZMbuiteKNodlUP53ohANvpyBvVLcebuOcSgRe1XnsBWt/F3T
 OT8t7q+oChlXce6mH0NU6Z6uokCu6Y6+4NhtQw7hwwfKdcqWAUY70JkYicJrsTwj8twRjm0
 roDP219WQIqexhjQdIeMK6cBZ7EG8YrfSNHBH+61Zf6bJxPd+zr1TwFtFr3g==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh1gK-AIkwcC8sepg-YsV4;
	Fri, 25 Dec 2026 09:33:48 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 06:33:44 -0300
Message-Id: <DNTPL8D5S29B.1SX3QZ5B88R6F@schn.dev>
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: "Jiri Kosina" <jikos@kernel.org>, "Benjamin Tissoires"
 <bentiss@kernel.org>, "Miffe" <miffe@miffe.org>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
X-Mailer: aerc 0.22.0
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-5-brian@bmak.me> <ay1Hby9B7oKRJ7JH@pc>
 <ay14zJFoSud56Tpv@bmak.me>
In-Reply-To: <ay14zJFoSud56Tpv@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540siY2KX0d_W
X-smtpcorp-track: WCTVnQDhR1yU.3zqofeyRV-A3.wLxD3wQJptH

On Thu Dec 24, 2026 at 5:12 PM -03, Brian Mak wrote:
> On Thu, Dec 24, 2026 at 06:25:19PM +0200, Stefan Ghetu wrote:
>> There is also an earlier patch from Miffe for the same headset, in
>> hid-hyperx [2]. Only one driver should claim 03f0:098d, so it would be
>> good to agree on where it goes. I think hid-hp fits better, since your
>> patch 3 already describes the protocol in a table.
>
> hid-hyperx appears to only contain mic mute button support for the
> HyperX QuadCast 2 microphone, and Miffe's patch adds battery support on
> top of that. I agree that this driver is probably a better place to add
> it, since it already has battery support for another headset.

I also agree that hid-hp is the right place for these changes to land.

> I wonder if these drivers should be renamed, so that hid-hyperx is for
> mics, and hid-hp is for headsets. Maybe something like hid-hyperx-mic
> and hid-hyperx-headset.

Funny enough, hid-hyperx-headset was the original name for the driver,=20
but was changed to hid-hp at Jiri's request [3]. The current state is=20
indeed a little confusing.

>> [2] https://lore.kernel.org/all/20261125012602.177917-1-miffe@miffe.org/

[3] https://lore.kernel.org/linux-input/82032so5-s251-1ns0-1090-56sq481328r=
1@xreary.bet/
