Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901860;
	b=WLFcnPr9B0FcoT1FK2SwDG5yh6ZpJVSGjS29ebzcrBp5S1LBOpDrM9cTDnTEa15LraXH
	 DAi+ow4GS1VLv1/lUucnynM8fF6ccCSGdshGNOPzNdKPri/XICR87Rht+jbuzvqasQ4zV
	 9bmRA+itwxPeRmRR8LASG/vrZ1u/MvIiK1NaQSYozVOa74xPEpZ8gNZkMiSOKok6L+y51
	 bkDDcgRnxpiVZFE7xVTbN20WldVExnrD4GaMSBpwU9dN6fOCeAFwQMkKEL9Tgdwwf/VHg
	 QEvZyEUUE808FyrtR45s5y1lVfcS67VIy9x/gSUiPcURfGyloBL9iMIOzg9YSL7nw6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901860;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=BiIdnt3csMImWlW23EXBxOKdTdZ1hq0lEW0SBjbzMzI=;
	b=IQ9C64BvH+i0IABj4/2lFh+JkCnI6FPeJ+RTuSlGtNmfboAgtHbhaZhveibpM17l5A+d
	 psykrIHTici3IGa2vz/MHwrzIw6UahR9Wi/WJyFwS+BCw/RYvjptLi2+vXKMpAsE98KE6
	 lFqYSEc6uEEhFFw+ZbqbMIVtV+TWXjpe0QMXP6HfWbqqXnw+9ZzwIIbWGSyTbRiU+rQvq
	 sUdqxtteutzJK7Ti/lYpkNuYIlsH9ZB0f2VODJVxcdi6HdcFreEMyJEXrkeM9Zz8YiKjj
	 RgUfPgdcQ1IeDlJvJP13pRd+o8ZAoJI4N6W0fHHsDHZQhRtzrHRvMmcdGKO8otl++JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=XU3hoBTu;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A09606A31A;
	Tue, 22 Dec 2026 01:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=XU3hoBTu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=BiIdnt3csMImWlW23EXBxOKdTdZ1hq0lEW0SBjbzMzI=; b=XU3hoBTuksQGseMxOX0wjQBPMe
	soLopj9TiugLBeDvjvksEqxiXp4GdxOyUlTqgxWnUI/zKFrUtrwdpCnGmMIXR55dmn2e5MjcznDVJ
	q/IzyVdFc2Chhj9wkzfMm/XP4WyQTNeHJlJL9EJfj7S2HtDTimn3kEh4fhiVz03wwLi2L26pZOM1j
	+jKofNKidMCRkLaToew/QjpW2Fv97bWlYQUimhWoKXrl21X/grhxCxxblT0Oafa5gQoRjugnl4lls
	h7Dl3Ay6AQK4GTS/XHEkKi/TZdyt7JgRvHaCbPCUSVAVfYp53STFCqxfm2DTHKM11EBBGzsnFLAlI
	30mZs/eg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfoOw-0018yy-2F;
	Tue, 22 Dec 2026 01:10:51 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
    Xinpeng Sun <xinpeng.sun@intel.com>,
    Jiri Kosina <jikos@kernel.org>,
    Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org
Subject: Re: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Date: Tue, 22 Dec 2026 09:10:34 +0800
Message-ID: <1797901834.4.emfox@debian.org>
In-Reply-To: <SJ0PR11MB77044B64DD189392A0BD9CBCF4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-4-emfox@debian.org> <SJ0PR11MB77044B64DD189392A0BD9CBCF4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox

Hi Even,

> I think these Recover states are mutually exclusive, so there's no need to
> represent the recover state with bit flags.
> For example, you can init like this:
> WRITE_ONCE(idev->recover_state, THC_IPTS_RECOVER_NONE);
>
> Then for this block:
> If (READ_ONCE(idev->recover_state)) {
>         If (READ_ONCE(idev->recover_state) == THC_IPTS_RECOVER_STOPPING)
>                 return -ESHUTDOWN;
>         else
>                 return -EAGAIN;
> }
>
> ...
>
> Just init as:
> WRITE_ONCE(idev->recover_state, THC_IPTS_RECOVER_NONE);
>
> ...
>
> Here only need check:
>
> READ_ONCE(idev->recover_state) != THC_IPTS_RECOVER_NONE;
>
> It will be more sampler and clear.
>
> Just my suggestion, you can think about it, if I am wrong, please feel
> free to point it out.
>
> Best Regards,
> Even Xu

I kept the bitmask because they overlap: `PENDING` remains set while the
work item runs with `RUNNING`, and `stop()` can set `STOPPING` while
recovery is queued or running. The work item needs `STOPPING` preserved
so it does not unmask the interrupt during teardown; an enum would
overwrite one state with another.

Also, 4/6 in v13 addresses your v12 comments; if it looks good, could you
reply to 4/6 with a Reviewed-by?

Thanks,
Emfox
