Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.210.91.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233075;
	b=etUXgmBYd5xK9zdkxACxPIjw5WvHPI9lcYNEhfynCH63Z0gV/kizSissk+oTIQSfXuJq
	 OII4Z87iqaCzrltxGl5AGNKAHaV7ZKuXRhMw7mbWCX147z1KFhepwGwAegfLqfPIY4ira
	 tGCqSgU4GwIQWB5cYQ4s6GB4ebsX21exCbTVLL0GxENOS/tqLSzSkbeZLiJmn8tDZ1NZt
	 FytB1MIqmr2qSqRnyQDT4XKVZLDXDyWPmmPow69KYOeUT4sjxC1FGLcWZd8rny2HPZ4Uo
	 0ttpdPAGwbovPNhCyHu+rDC6ciaqgp8YPZcGOtpjA0b1vSAwNrW755ry2vpaFMBQOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233075;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Ml1SIhdu7anws02sftmJc+aWbHo0X6N0mcKPdaEBnko=;
	b=chRY46DddHcjwi4X82yrwp0S38PaX59wcaix6XsEXsvuE4G1FQOuDm1p2PdSWAMScLo8
	 OvUmQuTVh8nK2CgeF/YXAacdUPyvax3moMYL+7IOI4PlKsFBimgvDEpx7pHjgPM+CTbGz
	 8A921Ex8v7KuJthJp1n9zOopVFOXT5njkiiQYoKf6VPkqLGACq+NucGvSV0kVeY+ucwVa
	 WSxLeVE2jZNSWau+OHSq1tecMlAIrCeMfuYWBjqs6F8X63al+TkqeU7atOxVAD/+AbaSc
	 ++JxCIIvjTsYjNXakDrRKHNyjdpX5hwOElB2z917Mgo0LAEhCuwbevrO6UoUhbZ9G7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tonguechaude.fr;
	spf=pass smtp.mailfrom=tonguechaude.fr;
	dkim=pass header.d=tonguechaude.fr header.i=@tonguechaude.fr header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b="qGR/HlLL";
	arc=none smtp.remote-ip=51.210.91.24
Received: from smtpout5.mo537.mail-out.ovh.net (smtpout5.mo537.mail-out.ovh.net [51.210.91.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8109E606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 21:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8109E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tonguechaude.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tonguechaude.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tonguechaude.fr header.i=@tonguechaude.fr header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=qGR/HlLL
Received: from director1.derp.mail-out.ovh.net (director1.derp.mail-out.ovh.net [79.137.60.221])
	by mo537.mail-out.ovh.net (Postfix) with ESMTPS id 4jwz152lL7z3x08;
	Fri, 25 Dec 2026 21:11:05 +0000 (UTC)
Received: from director1.derp.mail-out.ovh.net (director1.derp.mail-out.ovh.net. [127.0.0.1])
        by director1.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <dmitry.torokhov@gmail.com>; Fri, 25 Dec 2026 21:11:05 +0000 (UTC)
Received: from mta3.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.43.235])
	by director1.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jwz151z5sz6MH2;
	Fri, 25 Dec 2026 21:11:05 +0000 (UTC)
Received: from tonguechaude.fr (unknown [10.1.6.11])
	(Authenticated sender: evan.challias@tonguechaude.fr)
	by mta3.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id 0E843941DBA;
	Fri, 25 Dec 2026 21:11:05 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-111S00506ca2db4-9cca-4cec-bcbf-7fef13fae4bf,
                    85049ED8BF92D05B8E0AAE6021C041AE5FEEF926) smtp.auth=evan.challias@tonguechaude.fr
X-OVh-ClientIp:78.116.140.120
Message-ID: <ab6a0bb8-f9af-4188-927c-b28604246536@tonguechaude.fr>
Date: Fri, 25 Dec 2026 22:11:04 +0100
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
Subject: Re: [PATCH] HID: asus: Accept retval 1 from the Fn+F5 WMI notify
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261224155955.111196-1-evan.challias@tonguechaude.fr>
 <sashiko-outbox-287492@kernel.org>
Content-Language: en-US
From: Evan Challias <evan.challias@tonguechaude.fr>
Autocrypt: addr=evan.challias@tonguechaude.fr; keydata=
 xjMEakJtYBYJKwYBBAHaRw8BAQdAs1gFBbWXkLEDGPe6SGp4EQYxXkSYm/LiGCTD+5mUhtjN
 LUV2YW4gQ2hhbGxpYXMgPGV2YW4uY2hhbGxpYXNAdG9uZ3VlY2hhdWRlLmZyPsKQBBMWCgA4
 FiEEr3MqE5YrmJRxYYysb2ngJU4PGjgFAmpCbWACGwMFCwkIBwIGFQoJCAsCBBYCAwECHgEC
 F4AACgkQb2ngJU4PGjjlNAD9FrHRiyGwGWkbQ6BS3zXa+aDKig6k1w/gWEckm3YsErsA/39X
 GsZCXyKkKESTmGz2ZqywAfXjUIijbNnTS/xpQtYEzjgEakJtYBIKKwYBBAGXVQEFAQEHQPw4
 +ZV8E8zqvXaIGR1w7BmCapA2yC4h91hrXdupSMsoAwEIB8J4BBgWCgAgFiEEr3MqE5YrmJRx
 YYysb2ngJU4PGjgFAmpCbWACGwwACgkQb2ngJU4PGjjqVgD/TbDH5beKznDmgfc7shnA8aK7
 j0LylZzThU5ddMwN3oQBAOABd97XCzxrwycvglFmQ2ghw1LqsuWezHIebY9a3bkM
In-Reply-To: <sashiko-outbox-287492@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 15846196764787370883
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFIrlUoNlJwHs1jgT8awN6jW4fC61CPXW/aZlu4OOKC9DWFvzTAiK7FUEzSHvPy7gCg5V5/911ixzjQTJhvGYzkCDADiMJVGM3B1uNCsIazCOVL9049qhEECZmM7IYvQNqiXbPOVC5LxDyPHXRVhcr5H8McjV/doKwbMtMvtqosTqSOgTEUwUbO98N/TSiQbHwB33QfkTNj6LbwTJaWAQSbIFhIS4ripei8oyz82UPS93+DwYqLfdIHfmE5iAA5r3azCDedD3XMWfa7wEkli8kyiQNjCB3vemRho3iVhl4MV+FvhBlYj8VgiDGAlVsvnJhJ2VfS0qwuqU+WlbzZFLojOsAv+xD5H6NxfUqJac/KOJ/kwdXObMA2QFSSN+JCzp9PPfK4ks1FhBfILYdGS/UGNcInBSL0AOtJtS+aRPjNLVvj71ikJF6K9S8JBcnVkY1EM2l5u2bwm7Q4p8sB51VsVWGsewsPAX+TIU1l8UhouBFe+snVSAKIbGkH3s8elJ7WlKJnBj8Xr6dVw3H82sKn2iO8/h3kUSHqb9RmogK38wj0dxv9pquzTVS5yLpWt3aYXxP2Pg/00+bB695HRde96yxJFcJHQ8gZFnBHi1D+6i+1dPHYdgLw+7LMx2/p65h8fGYKHg6TTZl/TC1yavjBNtx+6VaW7B1qw/T95x8sAQ
DKIM-Signature: a=rsa-sha256; bh=Ml1SIhdu7anws02sftmJc+aWbHo0X6N0mcKPdaEBnko=;
 c=relaxed/relaxed; d=tonguechaude.fr; h=From; s=ovhmo-selector-1;
 t=1798233065; v=1;
 b=qGR/HlLLZM4k9idUHKlNeY455uaYscj1J0RbHHjSB7nx6aTpRUDF9AkFq48Qj6BBBTTed1vL
 pYYmp3PQG/19m+0Dn/ObLcoeQ75oGFAza1Hny0AWLhmXO+jOt0Pk2fq1WD+Rc6aC04AQbaGbXPo
 FVv/iVY5wm6hdpmCTj3hMs454jL/ZzBUL2AvyWLA9G4tMgvTXv6FRLnaL+WuAYjOwLPv4SCEwCF
 SBO7UKNhsjovVL2+NR/4W/bdR6TdzJFp4jaivCPYZc2oPfDBYt3JHK/303fTV/zS09F+lsoWoMq
 w2BfoxPLoc2+60MnPzOOqFAgmwYdg3npq6oPQgnE+QTJg==

Right, the check itself comes from c888d0bd055b; 1489a34e97ef is the
first caller that made it reachable. Both landed in v7.0, so the stable
range is the same either way.

I will use c888d0bd055b if a v2 is needed, or the tag can be adjusted
when applying.

On 12/24/26 17:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] HID: asus: Fixes trailer cites caller commit instead of
>    c888d0bd055b
> --
>
> commit ec1ef96366354dd9a9d0e2caaf0266d6576a8965
> Author: Evan Challias <evan.challias@tonguechaude.fr>
>
>> HID: asus: Accept retval 1 from the Fn+F5 WMI notify
>>
>> On a ROG Zephyrus G16 GU605MV, pressing Fn+F5 logs two warnings and
>> forwards KEY_PROG4 to userspace:
>>
>>    Failed to notify asus-wmi (retval): 0x1
>>    asus 0003:0B05:19B6.0002: Failed to notify asus-wmi: -5
>>
>> Profile switching still works. In the DSDT, WMNB/DEVS passes
>> ASUS_WMI_METHODID_NOTIF to EC0.SKEY(), which emits WMI event 0xae (handled
>> by asus-wmi) and returns One for known key codes, or Zero otherwise.
>>
>> Because asus_wmi_send_event() only accepts 0, a handled notification is
>> turned into -EIO. asus_kbd_wmi_fan() then falls back to emitting
>> KEY_PROG4, which can trigger a second profile change in userspace.
>>
>> Accept both 0 and 1 as success so existing firmware returning 0 stays
>> working.
>>
>> Verified on a GU605MV (BIOS GU605MV.329) on top of v7.3: Fn+F5 cycles
>> quiet -> balanced -> performance once per press on AC, on battery, and
>> after resume, without the warnings or KEY_PROG4. I do not have hardware
>> that returns 0 to test the other path.
>>
>> Fixes: 1489a34e97ef ("HID: asus: Implement Fn+F5 fan control key handler")
>> Signed-off-by: Evan Challias <evan.challias@tonguechaude.fr>
> [Severity: Low]
> Commit 1489a34e97ef ("HID: asus: Implement Fn+F5 fan control key
> handler") only added the caller in asus_raw_event(), while
> asus_wmi_send_event() and its retval != 0 check were introduced earlier.
> Should this instead be:
>
>    Fixes: c888d0bd055b ("HID: asus: Add WMI communication infrastructure")
>
