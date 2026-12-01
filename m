Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159249;
	b=3ngbr4Z6F54ZOuW7jo9nxg/oCKrmXLnYUc5950XLxt4xru+PUpxNUahEOY8ys4IEFt7c
	 bT6ftP/EQ0SkUITI27sj/cYbVm2rC9Sx21xUtjgcSHlxvPx712FAAh0dbrGCwZTIJhmEP
	 2qRKrtq+g4BPS6tJ7+Hw8TNPWlpjarlp2NzBwwxFVT4BOHbqEZ7nbfn1hj9TK89zqDrwS
	 2K6cw5aZwBOTgICWSnnQQdibPwGBBIMKI47qkfFZM3svi854ZJseKo2VYzELSEJgVWxdP
	 jg7wW1sVjk9L3qNU1Nery4fQjC6ISFcRW7YayvUnh98l+P4Ey4ejGk3rR+rqvTeCMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=J6d8U6qeOJlifOXm7m32Cg23OJqhFpKzhBq6FBfDKyo=;
	b=JDs/wfNsMzeFrNOBxJJ8nomLoqGHjkWKuijhctc43fQ9S/zzXvwZhVRKOWON/DcHacDB
	 78FpIGgpmL09dsl9vIU4/DFVA4WX/88Gnxnr/IGoigna6xf0dG9CgATd5SEpydoGFOstr
	 3ycK/x9To35AX0FRQB9vcl79B7eYDagy7extun0/JQLojG7x4QOU1ZPgz5/esKj9qymce
	 LHzcxV4BnNb7Xxq+WHb7jXx4L8x/sYmO09I+uMOQtGVdjlbjdhnAJg1UL3uMzjhUy9KJI
	 ElO7AnuAF7o/YDxy270rVMk+MQtPDYTwJLOhTfWRfWMpzxY4RrD+px9MSouCB3TVCzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EV/XgN+6";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E58F606A320
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 21:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E58F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV/XgN+6
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso11842923a12.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 13:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159247; x=1796764047; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6d8U6qeOJlifOXm7m32Cg23OJqhFpKzhBq6FBfDKyo=;
        b=EV/XgN+6T3hCnar3SGNJqvYWihJNMF1BHIgfFujG0GfpY4xkEk5zhsEcSJv2hCB/rY
         MlhbVJxMAsaCKTDTOcnxNT0oWdI92jhFmywpkBhkAcehhjl613DBVBLA2Z8SW96NZS9b
         wO1lg6YlR4Snnk+shSy/okbgcu7jxY6xo7niXhJucne5KgqB9Ssvm950OO4OK5oO64iV
         C1HjGOIFUdMJjn2UAreAiINB3hN4Gl2NwKTPCskFJabGbXOX57rzbyo9dmRXB+6DCCh6
         5hYFvhzgqCs2Kh+DJ89Fq5aVjjDR9pTFNyD3uZqWzJ2KgKJPX7/DVjz4TImGlm9dmFN6
         kUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159247; x=1796764047;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6d8U6qeOJlifOXm7m32Cg23OJqhFpKzhBq6FBfDKyo=;
        b=uNLmlzpcfu7NfjvTWIA7a+Bf+2cpYcgmfjKeFdpSlt86by46oYvyhV/iZ4rG4xmeKa
         aDZ62hyiK3LzFG0KOzo230RAw0bQCl7u8DgbG31vaK/uemWvidjpOy5wpzqqVxN6xrmU
         lMtKLQW+7D1wYwcTay6we/zHabAp8QTsQSazBDGfzdSJlqwzwXT6OJKaabUNgWt7vI6U
         Wp/GsW//kUNYrFYaZrp6iynXggK6yooiXsWWKFkeLyyT9hZaB4sA4abSc85fb+hm7jl8
         J7uIBHbqhFCYscc4r1CXDjsteZ9FVQZx6FiHkH96w1Ze2516XkK6VhsSCHpBL6SbT+83
         qRGQ==
X-Forwarded-Encrypted: i=1; AL+hErFJyREMTrfCIyOpnpSOoxEWI4VNWjoTXXh40hC+unR6odjanWXV9i9fLVN4yn8/+bA+AR7/rjJwlzhu2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+MWD8L+LRBOwnfwQ53w8lXVYXdaxFP4SPdgt4zRVE0vxZUUxm1
	mcjjaIgMrIDALLlgIOH+r/S5XfXNb+iGuHxOpZeRqH1HlAfvI/9LV5zS
X-Gm-Gg: AZFdTZfXpKCb8tl0OODEwg+VqVVxF2+H/a/7rBkgchAcg0Ypzaq7IfnS23qCeVi2AER
	5IqdXCYX8KJoaoqEPtOH80XhA1kJHET11dX+yftoOzeGYbfonVog+322L9IjQBNmpGMUX/mZD9n
	yV7TC6uRSDUkim/U+e1hQyQ9S1f2AbcW0sUgv6BhQ+qSfAsNkFLhXvVODkqpOMX+B+/kUw5f6sW
	gTsUepEUC1+oKHyCwdIqEbmHdrP1qyreA5o48y8QGQGM/hVu1uroLmm4BSiFOvJPlz/8f0f3Hm/
	zdsoTVvOnEO3niyJUSLHxOP1of5XPOTjb3LHPM1AGtN/9ViahT6KLnmk9fAqpgk844Blj0pn5fY
	TlyRoeZPWCMMiFGAKmZk3TPVtzTMGxEfzleJvFLsRnwmooYE3C0tRtyQyeRBlQXWFDKPPTF9oLS
	jSrctJeqYbV0hHkjxWfVpdw992joJwv/FrF1EexzvkAfaTXtGPleUI5VTkBIg4RB19G/7V8EP8r
	MRiG40qahJH/TjsbJOr1l5SgvW1lnZgfuHE+zrSXfvFv8eLrzMKcwC5aTWYFr18sRhH66bGp7pG
	Vx3uivMfrQjhExPqc9ldrSclxZvnJ//BnDUb2QtlKGUrdpeJZcvKZ2DdB6IjpRfrhNobhTaTGEx
	6/jwwSq7E4z8G6WYTSLE=
X-Received: by 2002:aa7:df05:0:b0:6b6:eefc:ae7a with SMTP id 4fb4d7f45d1cf-6ba37c7b05emr20237966a12.4.1796159246655;
        Tue, 01 Dec 2026 13:07:26 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm11582a12.10.2026.12.01.13.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:07:25 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Filipe =?UTF-8?B?TGHDrW5z?= <lains@riseup.net>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Bastien Nocera <hadess@hadess.net>, Rafael Passos <rafael@rcpassos.me>
Cc: Rafael Passos <rafael@rcpassos.me>,
 =?UTF-8?B?R3LDqWdvaXJl?= Stein <greyxor@protonmail.com>,
 Alexey Zagorodnikov <xglooom@gmail.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>,
 Roman Stingler <roman.stingler@gmail.com>,
 Lovekesh Solanki <lovekeshsolanki00@gmail.com>,
 =?UTF-8?B?S2F0ZcWZaW5hIE1lZHbEm2RvdsOh?= <k8ie@mcld.eu>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC 0/4] HID: logitech: add Bolt support with HID++ input handling
Date: Tue, 01 Dec 2026 22:07:23 +0100
Message-ID: <bLKv16L5TVCa2dJDszsN-Q@gmail.com>
In-Reply-To: <DN8TCBLIWD2B.1P74O5469HOL5@rcpassos.me>
References:
 <20261002-bolt-input-rfc-v1-0-333e1f350586@gmail.com>
 <DN8TCBLIWD2B.1P74O5469HOL5@rcpassos.me>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi!

On Monday, 30 November 2026 21:04:11 Central European Standard Time Rafael 
Passos wrote:
> Hi !
> 
> I'm happy to say this patchset it working great with my MX Master 3S.
> On Bolt, and on Bluethooth.
> I run it "raw", without extra software (like OpenLogi or Solaar).

Great to hear!
It runs great with my MX Keys for Business as well, but I still have no Bolt 
mouse to test with :).

> 
> Sorry it took so long for me to test it again.
> I was so busy with new work and life, that I lost your RFC email.
> I'll keep an eye for future revisions and keep re-testing it.
> 

No  worries, life is life :)

I'll come with a new revision of the RFC in a while. I received a test report 
mailed to me privately where using a Logitech POP Keys keyboard with this 
patch caused scrambled input (but mouse worked correctly!) 
Logs revealed that that keyboard uses a different report format than others, 
similar to what caused that initial mouse sensitivity issue.
However, I solved that issue by imitating the behaviour in the driver for the 
other Logitech receivers, and simply hardcoding the descriptor and format of 
the virtual HID device.
But apparently for Bolt, different devices may use different formats, at least 
keyboards, but theoretically mice too I guess, although there's no known 
example of that yet.
Hence, I need to do some work to actually read the real descriptor and 
dynamically select report format rather than just assume all Bolt devices will 
use the same.

I'm waiting for some more logs from the POP Keys, and also I need to find the 
time to work on this, but hopefully we'll have something soon-ish! 7.4 is 
already in RC, so 7.5 earliest.

Cheers!
Erik


