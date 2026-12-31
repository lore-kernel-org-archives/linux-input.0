Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.120.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741600;
	b=mRjMpK1srM0aWviysWMSFkV1n+BymbE+X+Lf7bUOVMW/ygYFPPZsbpGgJGqk4ONuZHSW
	 6dQd3CQ+5awymmMSWX6cAohyR1ZxdpxUCuSLKjK9WxnBDhdhv78UW2JptU52TxJmeYcDH
	 uu6YoRKvyCSal0wAOIHl4WQ4muoGKSKPCxijazQnTCfuacDgjMSz3REodhFxHFz0vSGdb
	 taA/zzW9inZCPqcR5tHmNC9HgDVhVtXw6p4ORfxt1YqFb8eEDxGJQu7rkfEcPmY0Hu7eG
	 wXX3WyBQtjpkTkvfkh6C0agVloeT8kLdFA5OBBO+VaQtgjeGTDuoaVpdvqfjeCSe58g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741600;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE:DKIM-Signature;
	bh=BNqWuNMS8F+WZ0zS+uZlYfUjhMVr9KqXpzjuWE8QDtQ=;
	b=qFAF3flh1kWh7298kATcsd8Dpc7YqZnpQ0+WaBP5zE89YcQmlgHjLdubDdZbZ++UIqvo
	 n0ewE9EfPz6ZBBwY9fsh3QvkFHguMIEkeeLLYtWf9pBpcaYLC/tBJMF7wwpKZXVPSA7/u
	 WMM3OMUtPuGriL6bET0z4/3YiomCXwk4oJdkYScl9LK80HJY6xtZnwkMUA4QmU9IUH6Jd
	 Mxj9rEnoHAozQcE72FQSUT3aTfG+XzLMW3SIigo8HkRq6gXEJ+2X0PNy5JwqJfxf5Mfxo
	 8N8vMaIzjGHccKVQpzVXKWeLNFYAAgNBEqgwRwElewXg7fNajNul2PvzA3wwf4KkiAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.120.239
Received: from 5.mo581.mail-out.ovh.net (5.mo581.mail-out.ovh.net [178.32.120.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32D4606A683
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32D4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director6.ghost.mail-out.ovh.net (unknown [10.109.231.97])
	by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4k0b4S16lDz5x8G
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 18:26:32 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-q6slb (unknown [10.108.54.171])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 1AA0980191;
	Thu, 31 Dec 2026 18:26:31 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-5ff4cb4fd7-q6slb with ESMTPSA
	id HBMXMFaeNms/HQUAmCtBqA
	(envelope-from <ardox@axos-project.com>); Thu, 31 Dec 2026 18:26:31 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S0084696b617-b1f2-496f-9527-4ea58e4fbfcf,
                    E1AFDC45E35E22F67BE3F86402259F9F462CD13C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
Date: Thu, 31 Dec 2026 19:26:46 +0100
From: ardox@axos-project.com
Subject: Re: [PATCH v3 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and
 harden hid-sensor-prox
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-Id: <MW9XQT.20S3C8NF0LGU1@axos-project.com>
In-Reply-To: <20261231131900.381a36ca@jic23-hlaptop>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261231131900.381a36ca@jic23-hlaptop>
X-Mailer: org.gnome.Geary/46.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
x-ovh-tracer-id: 11409869659815078460
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEtvDm7JD1cEPJvkxWodUGlyehI6HrYrz7XkH7TGqbdO8J2sQIdyXnMRbrh/+LdXN+0hwHVR3Rj2Z7RHc7gWqIYRAqDwZJg44/w+43HS811LtJ5DgdbSJazzgK7JSf+rojVnFr1oGmtYvDrCl+GuUGUooOh2mY7iNVKptPCkYpXr8iL4q8AUl77I8YHf0uV/h/46qEDPN3GM9rpIKcZqr8/7HMjU7wDJ1mNLbucCqb2xhhYb3/0lkRAXwHKtgxkOqE7hJ+E20V0NzuTb8B7LZB9rKBOt1dRbe+4oEoVbbVgNg3SlT8yiOviIQYU2/Xac/C8WsV++DcOVPI14OoFz2JvLzO/qrG15fIIG4K1HlPOJNhCkhKZcVw9QGhwn2AsR3KB1nZVh/hMLiONBfzRZowUvEuHr4xMwU2vVRvcZevSYingu8WFpvU1uQwBRd0NNH7j3w9y4b53j81gasE8XNgZs32b2JlQmqV4NrGM/h279aE/P2gWuJ4e1yyq9EBIZJYsmXIubblih+kbA7zCYYUZiDxvFSYmAhBlrxbSDbUtzQX/Qa228QuTxNBtDH0/Ye8ov5Ye37OEWvuhRyNGFxTaltKvN6jJP54Dp0NWPXrQDmoRo7BWztIjeiWI3O21KuEUvPCVd6xl04sLaoDhqmG1bFBGLSx/MoNogaESw6XvNQ
DKIM-Signature: a=rsa-sha256; bh=BNqWuNMS8F+WZ0zS+uZlYfUjhMVr9KqXpzjuWE8QDtQ=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798741592; v=1;
 b=FkBEyzf/iY8rIQ74w84phV3QUVXoT3F12Y7Dt1G9L3oCZJ1HB1CGHjTI6O4oN2m86T7VPtYD
 xUUfyA9k+GCq5tEM9YJfRTFAoRJ7J/Cuw6wWZ5H9ye5pw9vgFj23GGDBqw8Gva4czC1QafscXl7
 jXZl4m+e3rXEeBaYXz9IZij49Jyah9nV3mUIUKRWLuXLYtmpTWEXVj2sCSwerSvpeUVBiVUj5Co
 iZnY5Loi4cmd24nmrbvvjFbYg4d/VTwwAbW2Yh1oW2PlQDwmtrw5blI+xViDzVlPsTEnMT6Itdz
 W2SFsz8v0blpocb8SvBOsenH9AR2su3ajbPYmhVBaNyzA==



On Thu, 31 Dec 2026 13:19:00 +0000, Jonathan Cameron <jic23@kernel.org> 
wrote:
> 
> The discussion on v2 and how to handle some of the values needs to 
> resolve
> before this can move forward. For now I'll just take a very quick 
> look at this
> version.  Right now the scheme really doesn't present the data 
> accurately at all!
> 
> Thanks,
> 
> Jonathan


Hi Jonathan,

Sorry for jumping ahead to v3 before closing out the v2 discussion.
I'll hold off on sending v4 until we agree on the right ABI.

Summarizing where things stand based on your comments:

- Patch 1/4 (hid-sensor-hub): I'll split the refactor (no functional
  change: `field` local, `ptr += sz`, inverted 
`!callback->capture_sample`
  check) into a precursor patch ahead of the Ordinal 1 / NullState fix,
  use `for (int j = ...)`, drop the redundant `if (!pending->status)`
  guard, and keep lines readable up to 100 columns.

- Patch 2/4 (Shinetech 3277:0059 enum fixup): No changes planned.

- Patch 3/4 (NullState sentinels): Agreed that clamping in the driver
  loses information. Exposing a dedicated sysfs attribute (e.g.
  `in_proximity*_nodataval` / `in_distance*_nodataval`. Happy to go
  with whatever naming you prefer in IIO).

- Patch 4/4 (presence threshold): I'll drop the hardcoded 1200 mm
  default and rework this to expose presence as an IIO event with
  standard event threshold controls, while keeping the logic to
  read/restore the threshold across power-saving and resume cycles.

Does that direction sound good before I start drafting v4 ?

Thanks,
Adrian



