Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286538;
	b=ie6cPJSzAasQCp35YezRRRzV/dAvB9quENENAfazQAF2K3ttcVFAvH/kG5tgWkZ72EHb
	 D2arAE8eEP/iEJNRZwsQnHcn1NofeS4dQRHdLj5Mb6tBLNejmYgyy/ePq4BSg6VKKSMRU
	 88ziNYbu/4EEYUqfPRup9b7ySuPJDzRM2PJi0s252jXw1htHe4xI5bp5hlceNYRaUeQo2
	 +7t9fRDzWYuslNXVibCxzKG6uwx9w9hdYKMuFH02O+6u/TN9K9/D7HPbCCWuzMR1h+tmv
	 AfODxbOSoWHSxPNR4gGdtYiAww+RiLM3oPQUQ3+qNmTvqwFXfUhNSrizT79YWS5AkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286538;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=ssGo0bQwEAF6K30qTSkUV+VIhvau4bSfcegeVRftBzE=;
	b=VO/VHif9ncjqrfyt2S/zq1lVHAfB5dp3bPhQh05cLY4ucwO/Ntme4TSAnWJXd3LXpwqt
	 yHrbPCcKF3Y1vS6pNQthSwcgfPoJap6pQfi1Icj/h2h8guBJh6xfa7J78t1Ut0lnuasgh
	 zW48Vd+PmQ8ad+L6KXEHwsjU5XUZnzgusC1u0LL+k3o7Est7Ei/yY6JvfIIJ1+UXd294e
	 +KdqJEMxgTdN4GC6pTp/nSDp9BNDH3Z328oJ5akORB7Z7z5mFPleAMmlcYyWfVlp/kfUW
	 HpfI+Hqjq+x0IhE6fsAlswSU0Co4rEUNd0ir3OCGfmlu45x6EpJ89AdEPdh+QJBrdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=oCXi9GAu;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7C1606A31D;
	Mon, 14 Dec 2026 22:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=oCXi9GAu
Received: from [192.168.0.21] (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 143CF4C5E4F565;
	Mon, 14 Dec 2026 23:15:14 +0100 (CET)
Message-ID: <482c6c50-3b02-4566-b5d6-0d87d49fc0d4@molgen.mpg.de>
Date: Mon, 14 Dec 2026 23:15:09 +0100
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
Subject: Re: [PATCH 5/5] Input: s6sy761 - add support for ST FTS1BA90A
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261108-b4-s6sy761-fts1ba90a-v1-0-999b3cfaf82d@dxdmail.cc>
 <20261108-b4-s6sy761-fts1ba90a-v1-5-999b3cfaf82d@dxdmail.cc>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261108-b4-s6sy761-fts1ba90a-v1-5-999b3cfaf82d@dxdmail.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797286514; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=ssGo0bQwEAF6K30qTSkUV+VIhvau4bSfcegeVRftBzE=; 
	b=oCXi9GAuu3baaBl8wTpTEx8ZtVPboMbtOokdQEV/MD05FOxmFkmjk+iWjtt+F6h20t0SeaPg7my5
	1ZG1pVx2+gHxzXj7GhHbYro5ZRP9qO7J3EkVIyOEXHoTUTVzlqmEb8WcsjhKKCF8aZ+S4bTpA3Hl9i
	uYpm2vJphbTB4jZj+geDbe3UW38+4CBcWC3U0KIVq9DO2xaQ0DXGZ8J+clxED2Wzr4pdfzdC4V12UW
	/0Dh12OL2+/OHR9262Tc2CYgM3j1ut12tdb9Dhvs5LZ9QAOQv0De/j00IlZyu9J6qOSINhCv1CbAJg
	XrT0xw7jibBMB8a/fOYuPsL3EC7ZZXSQ==

Dear Nizat,


Thank you for the series. The Samsung Galaxy Tab A 10.1 (2019, SM-T510, 
Exynos 7885) has an FTS1BA90A too (I2C, 0x49, rails switched by two 
GPIOs), so I ran your v1 on it, on top of next-20261202. Two findings.

1.  Probe after a cold power-up fails

The probe at boot works (device ID 0x3936, panel 1199x1919), but only 
because the bootloader leaves the rails on. After an unbind, the next 
probe fails with -ENXIO and no message; system resume takes the same 
path, as s6sy761_suspend() switches the rails off.

With the rails switched by hand and the chip polled over I2C: unpowered 
it NACKs, it answers within 10 ms, and it queues its boot complete event 
(`49 00 10 00 00 00 00 00`) 10 to 20 ms after the rails come up. 
fts1ba90a_boot() writes the system reset 0.2 ms after 
regulator_bulk_enable(), which the chip NACKs. Samsung’s driver for the 
tablet waits for that event first after powering the chip 
(fts_reinit()); doing the same made three of three probes after an 
unbind work (event after about 30 ms). Retrying the reset write instead 
hung the transfer for 5 s. What I used:

     @@ static int fts1ba90a_boot(struct s6sy761_data *sdata)
         static const u8 system_reset[] = { 0xfa, 0x20, 0x00, 0x00, 
0x24, 0x81 };
         int ret;

     +   /*
     +    * After its rails come up, the chip starts on its own: it does not
     +    * answer right away and reports the end of its start with the boot
     +    * complete event. Wait for that before resetting it.
     +    */
     +   if (sdata->cold_start)
     +           read_poll_timeout(s6sy761_boot_complete, ret, !ret,
     +                             5 * USEC_PER_MSEC, 300 * 
USEC_PER_MSEC, true,
     +                             sdata);
     +
         ret = i2c_master_send(sdata->client, system_reset,
     @@ static int s6sy761_power_on(struct s6sy761_data *sdata)
         int ret;


     +   sdata->cold_start =
     + 
regulator_is_enabled(sdata->regulators[S6SY761_REGULATOR_VDD].consumer) 
<= 0 ||
     + 
regulator_is_enabled(sdata->regulators[S6SY761_REGULATOR_AVDD].consumer) 
<= 0;
     +

(plus `bool cold_start;` in struct s6sy761_data). Feel free to fold it 
into your patch, or I send it on top of v2.

2.  This firmware streams 8-byte events

Samsung’s driver for the SM-T510 (stm_fts1ba90a, FTS_EVENT_SIZE 8) reads 
8-byte events, and the chip agrees: enabling the scan queues two echoes, 
`43 05 01 00 00 00 00 01` (one left) and `43 01 a0 00 01 00 00 00`. With 
event_size 16, READ_ONE_EVENT returns both back to back, and 
READ_ALL_EVENT then reads zeros, so every second event is lost; with 8 
both arrive one by one. Firmware version (0x24): `00 27 00 17 15 05 05 
05`, touch function 0x0061.

So the event size belongs to the firmware, not to the chip. Could you 
check on the Tab S9 what a 16-byte READ_ONE_EVENT returns when two 
events are queued (for example right after enabling the scan), and what 
0x24 reads? If the Tab S9 firmware also turns out to stream 8 bytes, one 
compatible would do; otherwise the driver needs a way to tell them apart 
(a second compatible, or the firmware version, if it differs 
systematically). I have not found a reliable way to detect the size from 
the events alone.

Touch coordinates themselves are not tested yet (that needs someone at 
the tablet); I’ll report back with a Tested-by once they are.


Kind regards,

Paul


PS: claude-opus-5.5 assisted drafting the reply.
