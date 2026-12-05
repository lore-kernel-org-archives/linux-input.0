Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499428;
	b=qmtV7BnfwV6/MM3h2rJOlApqtBX6PXB9ITmBGoSLWeoWd5wR7yJDkmb8n/0vOIQZLbSt
	 p4HXQI75vdJTQ5xJ4eWnxHYEDmHF6q9I+odAlJk9/lOwyGXsAtbjvkZP8uVjb/V10BilP
	 q3dKvCZyzfZS9uScfT0n0tJpD2X21SNLNEykUKPG4M249EzU4fWmjtmzfc3eQBnFTygLX
	 LqOGx1CT+1nMtnvFPL9NvDgBZvUEBJ2q8OZOoXGKUfs9GrmaaX45NIlO5VPGSobFuAtyG
	 vcqYLeMuhg5xKjAuh9+/ypb66k1EkyZt2jEnl3esdfcAyr/RlTA9d7ebYR5IS5yLgsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499428;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pSRJs2iVT704FwpKb6mrhPLbQcNqMXCgXvLh74Nf4mY=;
	b=QbaBRMP6FH2OSYV6Cq1htAwSeBt8f9OGBqHLdQ/jyeSmTxsrIyh08wn3rAX8Lrt5ZZiE
	 LcXDO6mYM2zPgs1bVRIriKFnf6cFqkeCBRJo+JJQ0EDTb1pWPYmsapjMHy7CCN/M+vql6
	 NFt1BuX5wFbjJBnegKgRn/kMIYFrsREaBY/OHEeOMxO7uxpTSwbQ1+rebm0lLw94xfmF7
	 3YWINwPy/48ac1aoTD2mu4RQJQF3i2Fy3E5VGSN91CLo424oqgdbBo45L729hMVtMBe8d
	 WWMvdrdOfFx6aINFVqixhgNV39M95hrG4dMNBkRQh9WZ1pOcIFBjZDJG+5z1HIOnZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MEudq2np;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD6B606A32F
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 19:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD6B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MEudq2np
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id Zr7lxvbyKV16IZvZDxZ6NQ; Sat, 05 Dec 2026 19:37:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZvZDxbrTd2M28ZvZDxF6jx; Sat, 05 Dec 2026 19:37:07 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1467e3
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=UqCG9HQmAAAA:8
 a=PuPtyRGyKLQSZC3TfrYA:9 a=CjuIK1q_8ugA:10 a=Kzw2ibXTn4KUc_je-_D-:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pSRJs2iVT704FwpKb6mrhPLbQcNqMXCgXvLh74Nf4mY=; b=MEudq2np2O0ZyIu9600TeQqs/R
	qYnyOc97HM49931QORFOkPGg+Kob4irWAXoXBKXVm3KRvO+mvVXcMS9M2ymeAE0oXD1N8UcB3e3Oe
	61BKTlEREjxqQxNlxxEfzUeRKO3ihnjbmPE4PDKyQ+fYgFh26vlH5URb0VICugIT48jIM0N1HBGU3
	zAftZKIWDET10S39jvJmPu2nkvRNu1wbhBJr651yfwtBah7dopY5YcEWjZfPrBA3KgiWhBrbsvpQY
	f6G6Kgvv9HjTBFhPo0jV7yrvELVk67ioHk6YzyqDNKpOhKRIx2UzIYOF/tmdTw5Sl+mSbnJys7rGs
	30pra1EA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48120 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZvZC-00000001Qy5-3ClA;
	Sun, 06 Dec 2026 01:07:06 +0530
Date: Sat, 5 Dec 2026 11:37:05 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <574b68aa-14b0-4b52-bfc6-6a3e10244288@roeck-us.net>
References: <SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZvZC-00000001Qy5-3ClA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48120
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFC1WdhaE4EGqYaepMOdd+55yZAr+G33VU1uSMnDsZrUd44tzJnzv4k3p41FCECf13R1nev/zl9vvfD8NL63Mk2JHiwfUp0Z3flKoKeQoM6PJ6ozgSYp
 zDgawX6Fwv+QkLW0hIesrq7afKRZPok5qUQD2vZoCrpE9S2RmT9bFzUeBIM+06PKZKvX2+BcOnInJ6TOTXrTMk5t1Q63opnhXgs1EvS0XVrkWn1SQLB0P4m6

On Sat, Dec 05, 2026 at 01:13:36PM -0600, Victor Chernyakin wrote:
> This is a USB fan controller (VID 0x1532, PID 0x0F3C) that supports
> up to 8 connected fans. The driver exposes their RPM readings and allows
> setting their PWM duty cycles.
> 
> The controller can report which of its ports actually have fans connected,
> and whether those fans are 3-wire or 4-wire. The driver uses this
> information to limit the exposed sysfs attributes to meaningful ones.
> 
> Although the controller supports hotplugging fans (it can generate an event
> when this happens), I've chosen to not implement this in the driver,
> because it seems like a big headache (manually tracking and dynamically
> adding/removing all those sysfs files) for little gain (is anyone actually
> hotplugging their fans?). Instead the driver just queries which fans are
> present once at startup and goes with that.
> 
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> ---
> 
> I've included two nonstandard sysfs files that expose the controller's
> firmware version and serial number. I know the contributing guidelines
> discourage nonstandard attributes, but this seems like a reasonable use,
> for this kind of extra info? If not I can remove them.
> 

Please use debugfs for such attributes.

> Tested by manually poking sysfs attributes, and in CoolerControl.

Not an actual review, but this is what checkpatch reports.

CHECK: Please use a blank line after function/struct/union/enum declarations
#404: FILE: drivers/hwmon/razer_pwm_pc_fan_controller.c:103:
+};
+static_assert(sizeof(struct razer_pwm_report) == 90);

--> Add empty line

WARNING: msleep < 20ms can sleep for up to 20ms; see function description of msleep().
#451: FILE: drivers/hwmon/razer_pwm_pc_fan_controller.c:150:
+		msleep(10); /* Synapse seems to use approximately this delay. */

--> Use fsleep().

Let's wait and see what Sashiko has to say.

Thanks,
Guenter
