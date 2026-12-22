Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968426;
	b=1ZpIT5K7O5qfhDeHX5eWoz1BPnk3PR1DhZCaPmWxmdfvMyT4vcOj/KGj45e0uic2/vvP
	 RjBGsxdWUYM7PpCxRoY6m/4HxXhyeF40ignNf1uIQOJWhZjNbAP8HXTqXGBs+si1l2B1d
	 4C6YWlFKKZpS8mMjVjGgm+VKcWnkWjKy043vXFoNv5R+23Nxfl95mnUnA8MOCY9zNmPZx
	 Asg0O5yk7pNgzlqhiGacL4lJJdGdWpSedKnvzNStZ0CB3tYddHGR+cjRoK0YC+C5LlJHp
	 pFTRJ+TpyodzZmTIPVCk8Jpe7SSAEd3Q3/w6WwZml0kpBYBwflCjpJltjiGr7QvhnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=kcB+ofAubfBaTBQEzbNYCNiKYbDUnePLs/YyAZ7Ptmc=;
	b=jndL7REXedHdZRn6Q0+bu7Qchj9Un6qgfXZiBQs3FBfS2Flsdq00bfYWytOIYxm5wG1c
	 f4ucv4aeIt/rsi0fVy+ky+Npd200oc3CPx9reSHaicEuAKime3QBjqXT6OIjaN4/BKQ4n
	 QrQ2KTugCNLbkS+GwpsyYfk3hHwVgtusO4Nq8CmYY+h2yC+OYIyKtsLqdVwAqQ3dmRqTk
	 PBYl3mNWeEBLqvRgvu83q/fyV74DVS871HeVaAqiyuvIWuJ/FaHBKL8ur+xY2F9z69rbA
	 wA1GAe8Diqk0hmTl0OQ/sugUYoi4vL4+2j5oLjRbknGphTdih/R13S1KHJVzO6o5liw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TYD2oMgH;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0789C606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 19:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0789C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TYD2oMgH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797968426; x=1829504426;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=kcB+ofAubfBaTBQEzbNYCNiKYbDUnePLs/YyAZ7Ptmc=;
  b=TYD2oMgHOyI/Tx2L0gHBUeUdlquSEEyi9squatLJgYSCowWPvXWrHyUK
   BsWMggCE3kxINfiKHmeLCmIbp4TxAnUFdz/3uv3xjJauHxJWZsWBNf+mD
   /G7RLIC+A+dxoaVBmojryENS2He9+Vs+9QmbWJLs4gFmOO3GoZvacQMtd
   YiqMzy6vFK8yl3KGhpcJfbF7YiJ2VW2DJzqidcLEnXwrIt70n6yR4EZ3L
   p8/jj6xs4AZwLCP+J3yDYKOD2E4zbZM1roIPvBD97OOOh7V0nwrJiRWIU
   GQ9exA7PWK4/wL5cQFzHkIj2tVc6aG7N26PKWABRYRsBjhtFl3iG3s092
   g==;
X-CSE-ConnectionGUID: yi9AEOYFQieg6xfjPQXPsQ==
X-CSE-MsgGUID: OEMGxxzEQqKuAPeQeX/F9w==
X-IronPort-AV: E=Sophos;i="6.29,121,1794873600"; 
   d="scan'208";a="37711710"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 19:40:23 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:3082]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 0c980e9b-07a3-4ae9-ac46-6a195e0d1bba; Tue, 22 Dec 2026 19:40:23 +0000 (UTC)
X-Farcaster-Flow-ID: 0c980e9b-07a3-4ae9-ac46-6a195e0d1bba
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 19:40:23 +0000
Received: from [10.169.155.87] (10.169.155.87) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 19:40:23 +0000
Message-ID: <c19fbe1d-d739-436e-ae05-e49fb09ea237@amazon.com>
Date: Tue, 22 Dec 2026 12:40:22 -0700
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] HID: core: include product version in the uevent
To: Matteo Bruni <mbruni@codeweavers.com>, Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, David Rheinsberg
	<david@readahead.eu>
CC: <linux-input@vger.kernel.org>, Alex Henrie <alexhenrie24@gmail.com>
References: <20261217165320.7357-1-mbruni@codeweavers.com>
Content-Language: en-US
From: Alex Henrie <dhenrale@amazon.com>
In-Reply-To: <20261217165320.7357-1-mbruni@codeweavers.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On 12/17/26 09:53, Matteo Bruni wrote:
> Currently userspace can't recover the device version for UHID devices
> via the udev API. Compared to e.g. a USB game controller, starting
> from the HID device, one can recover the version from the PRODUCT
> uevent of the parent USB node; there's no such parent for a UHID
> device.
> 
> This is going to be used by Wine, to be able to report the HID device
> version for UHID devices. You can find the corresponding Wine patch at
> https://gitlab.winehq.org/Mystral/wine/-/commit/5c2d90f7a4d13c92b10b5c4d82171d22951ea32b
> 
> Signed-off-by: Matteo Bruni <mbruni@codeweavers.com>
> ---
> v2: Make an explicit mention of the udev API.
> ---
>   drivers/hid/hid-core.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 4a47deb9d833..918db22e8310 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -3004,6 +3004,10 @@ static int hid_uevent(const struct device *dev, struct kobj_uevent_env *env)
>   			return -ENOMEM;
>   	}
>   
> +	if (add_uevent_var(env, "PRODUCT=%x/%x/%x/%x",
> +			   hdev->bus, hdev->vendor, hdev->product, hdev->version))
> +		return -ENOMEM;
> +
>   	return 0;
>   }
>   

I tested this kernel patch together with the proposed Wine patch and
confirmed that Wine got the correct device version number from a
UHID-emulated gamepad.

Tested-by: Alex Henrie <dhenrale@amazon.com>
