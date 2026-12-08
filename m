Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752331;
	b=oAxFk9tTon45yeGuztEEpQmBW3We9HqNoe3pf6mxYNlDn+BL0NV5zvFJlc0Tf1VA2qZL
	 GJtnMfYRdDdlJ5pnc0ol+NRjOOqLVL2ANzsXR03S+kyn+9UzFr61sSpsKqXm83nTIoa7J
	 q0mj3s2Woc9b+h2M94RFr3r1kpwuWSgWtOJYG8z5DVBN/l/Lr0zB67zzCtXB1RrQywV6r
	 toJ8d1nzUhjsOHAm8CkIXur2wF4Q1unZgTobKIpzdY8rITMaMfiaKvA3r3779bzsgKaEG
	 YTnjfNdtwpsATx20y6tZlXBDMwjonbdXo1rzPPJeiK/MdVgHdCAnqLnyA+bXPshq8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752331;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=7M5KUpn0TqzeacM290sLtAmJxDBa8pBtW13hVQqDopE=;
	b=RmOUNiuOT4EgacHWp41XA+bWJo4Jfcdn+nDsANKuOTQSDOA4vjVMwxLHXVcRkj8CYjbY
	 CEOozNqDg7NZk6r1F7NTgB9e1XlcfM9Q0C+uVdNc1jlsaouH4ms40myEOyMDlgHrVreNe
	 KRjCdUFOFOccpWOyBW5RED5ec1dUcq3qfsgnws1krffPVi1Hm3Oep4HixXnKlo72cZOEz
	 SGbYILsov9sCN0zniE6SRMf0EghoDiXN1orDN51z25WzPolbdx7/yYhbjFQGW2OtMPUOR
	 c5HOhr0yLEQwOCOuEnYIhSmZAEDtzsM/l4TELX2g2IHuC24pK1bwHKIPKMMW71D754g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHAdDToY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C46606A336
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 17:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHAdDToY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39AC1F00A04;
	Tue,  8 Dec 2026 17:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752331;
	bh=7M5KUpn0TqzeacM290sLtAmJxDBa8pBtW13hVQqDopE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=VHAdDToY3uXHEYYjFfzqwTZLu92fCd44N8mUSiB/g+1spslI1D6vBYMzr6oQdodp0
	 qQmiEf5yMR3qmHDJG4Qna/xMkjhnjzZOXESvRvBQrIp/PDYW5IE/CmkkY3dWAEht2r
	 Lllcx9/jDDQ0L8Cqe/fUn+4nDVSlOV5shViCVWSRAko0hxRdb6U96cWL6qA4Kazl/E
	 Es+z3sekRSdr1xK2tACye+2V3cf8xZCq5H7gOEHH5BYkGVdjvUSCId/LMNLSZ4Kgbd
	 w6QCsjR5GVHEPF6Nz99xzhxju1/0FX+01hYIuAhZkrvsuncalifom/rmkVaVOo+atL
	 qhW4H0xdx7Wyw==
Received: from stl-compute-05.internal (stl-compute-05.internal [10.204.2.69])
	by mailfauth.stl.internal (Postfix) with ESMTP id 454CD780043;
	Tue,  8 Dec 2026 12:52:10 -0500 (EST)
Received: from stl-imap-11 ([10.204.2.102])
  by stl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 12:52:10 -0500
X-ME-Sender: <xms:yUMYawNXZznu9Ft77UAvcua9A13enN5OI8rC5MopZk_P9MRdRaxDNQ>
    <xme:yUMYaxySf_UuZbBeKdRTfZWOKchp7rH5WoqgVwr9hm9jA8vlOFg2ZHPacWJqIlsXA
    neR-DKcYYvMSnDw6hWV2SgoZZ4U7V1oR67IVLMForQD1Xw8RcAs0hFm>
X-ME-Proxy-Cause: dmFkZTG4Ue134wv4l5ltwuTO3b6An0lt/1f7/FpgWoGHoOjA7hS7GDe5Co4zc4NkYvEK2C
    Ma4/UaUcmPWFzGylBR68xiLpdlpljlB3YFEQGCOzk6LLXhquQoIs/mHlWouNNaZ5AoSFNH
    bUkoUMa83n0M3B44ieF44gDc0oHtNpTYyzkXOeNZhkqFZvJBxpy65kAjODH02hF5MBtWq9
    c73Rdz081/J6iABPs+DR3AqbmdbErFUIQslKTj5WO7x/RtwDnYX3fFFVip+ye+VYG2ROpi
    d6n1pRhG7l0F7AgwMdz0mvgfjZgxPN7A9FQOxz0L3D2ZFr3EYxefkePadi4B/BLKNhMjcV
    pWNJ3J4SdZR5nBJ3Z0Gjir2sWPPARjMDwGvofBjNNJc77er+C+nUoeV8PKAlb4XS8x7aeP
    2f2CwDyGqkFoNRGxDyuhf7eeDj76vlxzvFNTBiztSqJAII+WB71eheTNy5r6sDB0l/DzSG
    3ayNsNbQZAqccZdcFy7fdHTrxd3vgR9m/U0bDij+OSXf/m/8sPIowKzupkPYxvJ55drg3R
    IWGF0hrcgSUMxN6Ima1X4kjZhPKQsfNNAvHym1XQul4xHrtURjCzxfkeNP1bru7QnO4A7q
    SF0n2BIjfbZpv5nl2AGU154JIKgk/Apa7cjiBMrQwY49ANWdHxXIgLZLW4Lg
X-ME-Proxy: <xmx:ykMYa5uAVufduJrLGjpYM3HFMcmhiMTfsgWPZzS5FXJHoBMJAyLs-Q>
    <xmx:ykMYa03OZfgRzR_ysDmfSi9ljOLfJeZIcR0Dy-2HzhgjHW2cj_jrjw>
    <xmx:ykMYa3VfEgNU01zO8oN1AHNNJ2I3vD4mP1NXaKrtw0N-nY-u8cee5Q>
    <xmx:ykMYa6sl3M1wyt3_xVlSjJqrnmkDsuHED6vBLOAMGOhnCoGD-lVP4g>
    <xmx:ykMYayzwEMnBv53AcnhoDxU02x5GqDycLBZLSIXf88hjznjLzH8E1xWc>
Feedback-ID: i927946fb:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E067419C0073; Tue,  8 Dec 2026 12:52:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:51:49 +0100
From: "Leon Romanovsky" <leon@kernel.org>
To: "Johan Hovold" <johan@kernel.org>
Cc: "Johannes Berg" <johannes@sipsolutions.net>,
 "Marcel Holtmann" <marcel@holtmann.org>,
 "Luiz Augusto von Dentz" <luiz.dentz@gmail.com>,
 "Chris Lu" <chris.lu@mediatek.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Mans Rullgard" <mans@mansr.com>, "Dan Williams" <djbw@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 "Alexander Duyck" <alexander.h.duyck@linux.intel.com>,
 "Bart Van Assche" <bvanassche@acm.org>, "Lukas Wunner" <lukas@wunner.de>,
 "Alan Stern" <stern@rowland.harvard.edu>, "Jaroslav Kysela" <perex@perex.cz>,
 "Takashi Iwai" <tiwai@suse.com>, "Cornelia Huck" <cornelia.huck@de.ibm.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Andrew Morton" <akpm@osdl.org>,
 "Jeff Garzik" <jeff@garzik.org>, "Nipun Gupta" <nipun.gupta@amd.com>,
 "Nikhil Agarwal" <nikhil.agarwal@amd.com>,
 "Pieter Jansen van Vuuren" <pieter.jansen-van-vuuren@amd.com>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Dmitry Torokhov" <dmitry.torokhov@gmail.com>,
 linux-wireless@vger.kernel.org,
 "Luiz Augusto von Dentz" <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-usb@vger.kernel.org,
 "Greg Kroah-Hartman" <gregkh@suse.de>, linux-sound@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 driver-core@lists.linux.dev, linux-input@vger.kernel.org,
 "Takashi Iwai" <tiwai@suse.de>
Message-Id: <7a825840-393a-45aa-92bd-6545560046ec@app.fastmail.com>
In-Reply-To: <axgr98eF__O2vcL5@hovoldconsulting.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <axgr98eF__O2vcL5@hovoldconsulting.com>
Subject: Re: [PATCH 00/19] USB and other fixes from device trust series
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, Dec 8, 2026, at 17:10, Johan Hovold wrote:
> On Tue, Dec 08, 2026 at 06:01:10PM +0200, Leon Romanovsky wrote:
>> This is subset of the fixes collected and two changes
>> during development of driver trust functionality in
>> driver core [1].
>
> You seem to just have ignored my feedback on v5:
>
> 	https://lore.kernel.org/all/axZnukR7a9XCpXm5@hovoldconsulting.com/
> 	https://lore.kernel.org/all/axZqQY8bMV_-exyY@hovoldconsulting.com/
>
> Please address that.

I'm traveling now and missed that.

>
> Johan
