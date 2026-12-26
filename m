Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253383;
	b=ywVA/QK+57TXQeFwGjpE3DETboUpOAqEkNY0kkN6s40BRmPawaD1f97QD2DO/b35xdly
	 B9ahzoSvxnFaA/wF86kRxrj4u9sn6d+uObV85fr/D8PgGMdpBRjoaJe30x0MfUzWUoLOh
	 JENwOF8mZwhbh3e4wiLEWNJGhFSMlL9hwLQZoP3AGUkwJedeYvm1CW1GFVMQDSsWke9Me
	 p8r2JElTFDW/ZkXVX59WUKzhGVgcYwHbf5yK0VrzXIwOTB5m6XouHpSpaMGvpwOsmrqER
	 G5JFDPEPaIwCHVcNdLKsKDtdmprVuZPZpaM4FJ3mBE2z3dh97//lyBN/78kF2XUfb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253383;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Rspamd-Queue-Id;
	bh=RjTfwit7JT22aav3elEMmQjuk/C9NzZU3wzJA2LyEX8=;
	b=wPt8uX4Kv0g1j88LuU5yW6fTaoi70wY5GGGKcyaBfVmxZRK77zdaxProOhwZ1/C2+Pwe
	 pBBhzFY5xrFS+Iu8AS6hMJzsoFrs7FSjanOtqDZXI/hhwY/Sd7mZ1yxiJz9hIeht9h74/
	 Mx7YOiLDhA+BkAapKJkTk3LRFDYzmD+RXCRt5bOkB4hzxzjbXMLgGDogHMxHUk0rJL8zl
	 DU/bJyqQlkS0hzoi9Lqg14rSuT8glXxQgaIXMQzaAGTSl6PVBh7tbqxRdjLHZdI4oMfoD
	 xmmSocRMQRpKH4ofBxwpH+v12vS3yb9J0Fw6UNoKOu0i9cCeHtOD2yuM4Y263+HF/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DFF606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jx6Wc6t30zMlsG;
	Sat, 26 Dec 2026 03:49:32 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
Date: Sat, 26 Dec 2026 08:19:28 +0530
From: Brahmajit Das <listout@listout.xyz>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver
Message-ID: <ay8qtpQbvlbV_TPE@listout.xyz>
References: <20261226023231.514759-1-listout@listout.xyz>
 <sashiko-outbox-288607@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-288607@kernel.org>
X-Rspamd-Queue-Id: 4jx6Wc6t30zMlsG

On Sat, Dec 26, 2026 at 02:43:19 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] HID: jiffies wraparound and suspend staleness in
>   legion_mouse_update_battery()
> --
> 
> commit c46422380f029c6b5ac68ca49dd46ac0eec1c798
> Author: Brahmajit Das <listout@listout.xyz>
> 
> HID: add Lenovo Legion M600s battery driver
> 
> This commit adds a HID driver for the Lenovo Legion M600s Wireless Gaming
> Mouse receiver that exposes battery level, voltage, and charging state via
> the power supply framework, caching queries for 30 seconds.
> 
> Link: https://github.com/krisgfx9/Wireless-Device-Battery-Monitor/issues/4548
> 
> > diff --git a/drivers/hid/hid-lenovo-legion-mouse.c b/drivers/hid/hid-lenovo-legion-mouse.c
> > new file mode 100644
> > index 0000000000000..62b548a54be0a
> > --- /dev/null
> > +++ b/drivers/hid/hid-lenovo-legion-mouse.c
> 
> [ ... ]
> 
> > +static void legion_mouse_update_battery(struct legion_mouse *lm)
> > +{
> > +	u8 resp[8];
> > +	int ret;
> > +
> > +	lockdep_assert_held(&lm->lock);
> > +
> > +	/*
> > +	 * Rate-limit queries rather than successes: a sleeping mouse does not
> > +	 * answer, and every property read would otherwise wait for the timeout.
> > +	 */
> > +	if (lm->queried && time_before(jiffies, lm->last_query + LEGION_CACHE_TIME))
> > +		return;
> > +
> > +	lm->queried = true;
> > +	lm->last_query = jiffies;
> 
> [Severity: Medium]
> Can this jiffies-based cache check freeze battery updates on 32-bit kernels
> and return stale readings after suspend?
> 
> On 32-bit kernels, unsigned long jiffies wraps every ~49.71 days at HZ=1000.
> Because lm->queried is never cleared, an idle gap of ~24.85 to ~49.71 days
> makes time_before() return true without updating lm->last_query, serving
> stale values (or -ENODATA) for the next ~24.85 days.
> 
> Independently, jiffies pauses during system suspend, and the driver neither
> registers .resume nor clears lm->queried in legion_mouse_reset_resume().
> A read shortly before suspend therefore leaves stale pre-suspend state for up
> to 30 seconds after resume.
> 
> Using a 64-bit boottime timestamp such as ktime_get_boottime() for
> lm->last_query would avoid both 32-bit wraparound and suspend staleness.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261226023231.514759-1-listout@listout.xyz?part=1

Both are real, but minor.

The wraparound only happens if nothing reads the battery for about 24.8
days on a 32-bit kernel with HZ=1000. UPower reads it every 30 seconds,
so on a normal setup the property never goes unread for that long.

After resume, a reading taken just before suspend can be served for up to
30 seconds. That is harmless: the next read after the cache expires
queries the mouse again.

I'll switch the cache timestamp to ktime_get_boottime_ns() in the next
version, which fixes both. I'm holding off sending a new version just
for this and will fold it into any respin that review of v2 requires.

-- 
Regards,
listout
