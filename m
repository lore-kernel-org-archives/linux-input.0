Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915316;
	b=1HqJmMYj4yXrSNtfjEbgcMd3iltKIaSUAa6kVNdTwX/OuIyeudsFFBlR4vz7+aJdg8Lc
	 GQRNVZQZFpv7XJE9lV4ZlaHdVPvlFx8OuS/OS+7KKdcT+suCDOdYuu6aCdQgtgTKq9GMy
	 qIuu2YMpmht1ewHywq53aVzNpUMp35Bdqy6X/YEhmi+utirZeOMNMIt6SkZ0FUOJQS9ij
	 GfjEPhwbfa2R4mF0jyvDnM4+NuZHMs+BIgM011OXsaXi6sHtDlHuJpv2NfzLISKp0Tr3H
	 3+l9VKxXujItI1ijYDh+3PEnCoIKhF14C0wHgy3rNhlQI9JBRVbZe4uIttoGzhfiddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=ZjsAW5jM2jEFB5W+lqHIkrDHCmaUBWR3S/hnG88++2w=;
	b=qiAWRLpWolbbCjJZZSKA192LaIi2XdFj84KRIGBrair8QpjByq293xtfR7fg+jM/nAxV
	 nhk1zXf4uON74ki/ETdBgtXtoLUvzPjaLAPRIiKbSn8F/v8hMHMglE72BKiyu20C6rBCm
	 iBjnZbHX5LByMzKWafp4hMIoTzIVXOmc7b+mvKjJc8c3/1Svhyub2PIN7lUCwfCw2l1a5
	 LnbEwmjSvd8/qHJRYcePu+YMHs7/rh9qEA6Wku+KSOIj1WklARlgMDwUzAR7RZsl21Vuf
	 fjZ814AcoR0rp8w2JrBxwsp0IPLMz216V2u6nL2w8EYRaBPaEIA1FUN3feztnvYF81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=XQ5Sm3NT;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE559606A31A;
	Tue, 22 Dec 2026 04:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=XQ5Sm3NT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=ZjsAW5jM2jEFB5W+lqHIkrDHCmaUBWR3S/hnG88++2w=; b=XQ5Sm3NTyk/pLSFXBqGodIYEzE
	3Mqx/wVDRN9opUjpzZ5vaU40lJuAPYZzWgyMyMFET5mtAwaRAT9LziD5DLX88UmdrUfIp8Wd3xvsM
	Kqxl09WUOqWL88sXmWIzh2TxvGrzlMjeqKq67OYhAnO9py/uvlQTTqz6697hK4Jst15h07p6NTAkr
	xnyhHvpfPm2QNMb2eUIUn9AH/miFGxadI23Lkt18EGu8FD2LpJGoBQaVxB1vhQgYiG7xS5Pw3r9o9
	YPRcATij9LsMFVDpzFxCA2vMAi2wUFVuepOHPNMsPEUfsbnu5HA/sERDAMpY/nWj8dRlMYm8LqKTv
	LFAUQHuw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfru1-001GYZ-2h;
	Tue, 22 Dec 2026 04:55:10 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
    Xinpeng Sun <xinpeng.sun@intel.com>,
    Jiri Kosina <jikos@kernel.org>,
    Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org
Subject: Re: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Date: Tue, 22 Dec 2026 12:50:00 +0800
Message-ID: <1797915000.3.emfox@debian.org>
In-Reply-To: <SJ0PR11MB7704A6338CF4DD6522FEF981F458A@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-4-emfox@debian.org>
 <SJ0PR11MB77044B64DD189392A0BD9CBCF4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
 <1797901834.4.emfox@debian.org>
 <SJ0PR11MB7704A6338CF4DD6522FEF981F458A@SJ0PR11MB7704.namprd11.prod.outlook.com>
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

> Then these state names confused me.
>
> PENDING means recover flow pending,  RUNNING means work item running, STOPPING points to driver want stops the recover flow.
> They refer to three different entities, but share the same name prefix and are placed in the same enum, which can easily cause confusion.

I agree that the current flags describe three different conditions:
recovery requested, recovery running, and stop requested. Sharing the
`RECOVER_` prefix makes that hard to see.

> Actually, this issue is easy to resolve. I suggest using a single entity and refining its states. For example, use the recover work item as the entity: THC_IPTS_RECOVER_NONE during initialization and whenever no recovery is needed; THC_IPTS_RECOVER_QUEUED when the work item is enqueued; THC_IPTS_RECOVER_RUNNING when execution begins; THC_IPTS_RECOVER_STOPPING when the work item needs to be stopped; and THC_IPTS_RECOVER_STOPPED once it has finished or has been forcibly stopped.
>
> What's your idea?

The five-state model can be made to work with atomic transitions, but
`stop()` has at least two different cases:

- a write is already in flight: `STOPPING` is true, `RUNNING` is false,
  and the IRQ handler must still wake the thread to deliver the write
  completion;
- the reset work is `RUNNING`: `RUNNING` and `STOPPING` are both true,
  and the handler must not acknowledge status or wake the thread.

A single `STOPPING` state cannot distinguish these two cases. `STOPPED`
is also not needed: the port state is already `DOWN`, and
`thc_ipts_start()` resets the recovery state.

There are two ways forward:

A) Use a work-item state enum plus a separate stop request flag:

   - `recover_state`: `NONE / QUEUED / RUNNING`
   - `stop_requested`: boolean

   `stop_requested` is not a work-item state, so it stays separate.
   The enum transitions need atomic updates (e.g. `cmpxchg`).

B) Keep the bitmask, but name the three conditions explicitly:

   The field `recover_state` stays an `unsigned long` bitmask. Rename:

   - `THC_IPTS_RECOVER_PENDING` -> `THC_IPTS_RECOVERY_REQUESTED`
   - `THC_IPTS_RECOVER_RUNNING` -> `THC_IPTS_RECOVERY_RUNNING`
   - `THC_IPTS_RECOVER_STOPPING` -> `THC_IPTS_STOP_REQUESTED`

   No functional change and no new atomic primitive. The stop bit can
   coexist with the recovery bits.

Option A has clearer semantics, while option B needs no lock and does not add code
complexity. Which do you prefer?

Thanks,
Emfox
