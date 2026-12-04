Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796361115;
	b=aEt98yIbX3sCqJLeST9piQsAL/JzEUu8jJjcTQjCf2Gz1rFO4/BewP/knq19325OluAs
	 9Y/2Cv1vJ8q8h5gRFv8KQ5YR7ZD29FIysrSw+WHeyy5cmWE7fQMhNuhReHGA8MS329UCj
	 pO92XfDa23nUV+5kl2e6mSS+ZtETMg7KMSLUiJSOoFDbLo1nDGJdTYb+oO7j7SFaUeCtt
	 RI3H4tZ6Y8urKEp3QCbbPrViF6MbUqvyLk2dluZT0iA3TxBuaSp1q1k2h7n7tv1pJONsL
	 m368PlJnCW/vSJ5dejX4wkbmp1kw2q5gdmvOdUPz2awSypOCh5873lgpJs+Ojw17Ejg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
	b=MTEqU6uK1H6n9aLmVt7zhX6n9lGKBc5sJ8lx+L8371l4NJzxfxw9kFzI5jDymQq6aiam
	 PY/VtpVuOqsGv8HvgNuK7nRw0fOAtOIF6vR4EVUNBCU0YJOR5XGa0FemDA79CV3/0VULE
	 us0X5TsktWaNPxkGW9CZA3Y3qO1xgJ57L5zUL6oBWTYjTrV9YTNoJWw89SKcWazQH1QJe
	 dlixa1yJec2nOXYXSU+8CDYK9a/sK+IVvhY7c/1adO1A31PWWMdmMiEsuSgTbSJ7OoPR/
	 L8pmlPc+0FBtT00PDchQQHj0+VO4kwNDFGUo5BJO7SK7EVMjZsRB46x+OPI8p55XZvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtS2xm0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0969E606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 05:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0969E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtS2xm0D
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f12565so398188c88.1
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 21:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796361114; cv=none;
        d=google.com; s=arc-20260327;
        b=Porv/g8vwIPJk488U2Ww9XqSKlXU5+A30AL2rpT3Lxp2E+hwmXGyDKSNkvOnVr3Szv
         Q3tMuZwdcsiIFcAz5iZwy4lsaz7PgGDdc7xcTodyy+FWiQagXWqlDKbzwokuytIksBln
         o37DOylRBXdMg5milh5UqHyckEd7MVYQz514BBOp0CW57wOt4mJpe3M9dtlf4FtUQp5Z
         PZa6jsmZ+UmDCxs3omc2yAr+fmU64OE4sicQ5AVbwc7+ht1lvRzWpW9F2gz6Yg6zgArs
         0xkvSia+uq/kWKEo54+vP85l53kClDYo0rg9SzFWRbM366MhXuYNYzGsW2YLW8Zdsgw1
         uAGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
        fh=YBcehSSY7yx80850h0oC2gTKJH00a3ZvcfGC2mseCV0=;
        b=rBKLNNLe9BCCX2xIbsGgaIY1qvATY3IzDv9g2MY0sHiKgTuY0k9Xem7FOoG/Xf9/4Y
         O+VN0Q+ZDnzGNrK+Ov/QXxaxZhXzPZh/b8hOBst/H29Su8nrySt7qbgut8NxvqhIfKR8
         t9raQCPVksFpKNjTyzF5SAfefxT6rkHsPxDknxv6rhmWW4EjN1vVPDYAd8d4ttyYvdhW
         N7dPfrAVLa61I7DfE3ytrSTTYcjFiUNjrBaesJdfOAazGOia2KePBvQ6+7sIQdhk1yA3
         CSrg4pDYi+lFtQPeNCQB9oAee4suJtyOGSFHiM9W3yznvWleX0w5pgJpEckFyx4/8PsZ
         nQGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796361114; x=1796965914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
        b=RtS2xm0DBLcU2kTeHIEiSbJRDlto070axJiMgGCWogSSiL4WjqAVY/C0N63z4uH2di
         0zasrhLWQ0KWY6uabZ/WwnIDLXSKtv2O51dSOBJ2EHIFmqlG4zWsKqN4KnDjMY6BtD1j
         LKuk0TercUisZtjHQWLz3+FeE+Thw0wX1YI15B+sQ8HlUBiBVO6hJuVzONQY3BWDBz9G
         94VmrkRX7AQzrr8DUhdC42GwAX0ArjLha1PfrMTLjaC8W1M60pWDqk4YHXV6RifxppYy
         XaEN4XaAdoVNBwArJvlDeIX/bHBTdj12pdydKo0vDMeEtKuV6h9HMXFPLYJdXyF90fQK
         FjRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796361114; x=1796965914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
        b=TWjqbAwH8+ude8pvRVwjzKqHJKu9rRxjKFlTJZA5qAsdRP8aAl4tiz8R54h3mt37td
         VkQ2zZ5EDLKhjXzWon2p0T5w4zx8vrVBYTreVmtGulEHK+wKB/McltpYvHvZC3QCHe+6
         CAjwGC0EFEJ6G6gKBk3RBlctsf0QFV6WFrUrhJBgZ9WEv995ui7aCAiuHsBrCOcz59rS
         xYolsRy8eIfInYzxlwvCsxNizq63a0+vTJElxd70TYZjyNvEN9HgR6cRpuZtub7CQ9KO
         L/4nYGBcbpa+8Q69go6HMX7NA/53OHfFIOk0k+C3QAzKeRlArItSe4/BYSCxxuZ2cNno
         5b3g==
X-Forwarded-Encrypted: i=1; AL+hErFQaZg0tx4x8nEZAoAXfiwSF6L0odOMf5kQPXDlLv5YxcQye0PQSZ5JXxrMI42kNhVER6ykdkhVCmHHiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZLwYF/Nf90FabULQK036S71UbTo3T+YQJ3d/m5r0nFq26vTmh
	BpMugo1BMXwLREIBLq44gwrqbArwC+Ey18J4SfjN0HAz4i5lAHd+1nELo87wsp/7EnfJ/2AkLmm
	DJhiEV6WKbIFVfTAa3sR+FpSNeDjyPNE=
X-Gm-Gg: AZFdTZdHGrdo+AO/PG8koqHh90Ecn+t3eGfAoj+lyIMiAZbez4CQW7idComSTY0OPr/
	nXDe6V7ZYHYrasN8yPD8/Ctttu6D4glRmKM26wN9h3RWxz0IDdPvyzdI6ZDX/zmb0ll+whIJTUB
	Xi/yFhAQP1dQA8G95Hdf28rJgUDjagYBRVb/BtLa+qmDQJ5JT8ieU8h+WX3JfnkLtDayM9IOrKJ
	qyKOg+JhEF++0FGSxoMT+kjT8nHn+JhpgwjBSHdZWqAtPwgrFTrLkMAkGBmKnk1Xu/0USungmzq
	4nd77CHjG1Si22OPJCN7ppEtYC6KdR2Z9KVpfKEJT+ne4ToOzdpvu5ok62I5eKjVUTDyODRu7jd
	0Vw0vFPCIQZ/6xYzANxzcauyUWagW3+q6KDOmdg==
X-Received: by 2002:a05:7022:f905:b0:184:992:c9ec with SMTP id
 a92af1059eb24-1b5d726bf91mr947571c88.38.1796361113934; Thu, 03 Dec 2026
 21:11:53 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261017013956.2440130-1-derekjohn.clark@gmail.com> <q0185s0r-7nnn-88s1-3362-850r670n8n7s@xreary.bet>
In-Reply-To: <q0185s0r-7nnn-88s1-3362-850r670n8n7s@xreary.bet>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 21:11:42 -0800
X-Gm-Features: Aa3M54rNiaJFogupCmhCBwQOLzyiexIMbeqeelGqjhWQfHmF_Zu5Wv1BuywtZQc
Message-ID: <CAFqHKT=h6P0i3ihoW=ca62UPhQYZd4aURufNS=FVUwB16giEkg@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] HID: hid-lenovo-go-s: Fix various bugs
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, 
	"Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:54=E2=80=AFAM Jiri Kosina <jikos@kernel.org> wrote=
:
>
> On Fri, 16 Oct 2026, Derek J. Clark wrote:
>
> > This series fixes various bugs in the hid-lenovo-go-s driver
> >
> > Patch 1 fixes a dropped error on return from mcu_property_out().
> >
> > Patch 2 creates a mechanism to ignore stale responses if they timed out
> > in the previous command.
> >
> > Patch 3 fixes a deadlock if the device is removed while cfg_setup() is
> > running.
> >
> > Patch 4 adds missing pm_ptr to the reset_resume function pointer.
> >
> > Patch 5 adds a kobject_uevent notify during reset-resume to ensure the
> > os_mode return is caught by udev.
> >
> > Patch 6 adds a suspend callback to cancel delayed work and re-queue the
> > cfg_setup if the device was suspended prior to or during the work.
> >
> > Patch 7 moves attribute init to the end of cfg_setup, ensuring the
> > attributes can only be used once the MCU is ready.
> >
> > Patch 8 reorganizes hid_gos_cfg and renames it to gos_cfg_drvdata in
> > preparation for later fixes.
> >
> > Patch 9 moves the static led_classdev to become a member of the drvdata
> > struct.
> >
> > Patch 10 moves drvdata from a static global to a device allocated
> > struct.
> >
> > Patch 11 stops and closes the HID device when probe fails.
>
> Some of the patches don't apply cleanly any more (sorry for the delay),
> could you please base it on for-7.5/lenovo branch and resubmit?
>
> Also, it seems like some of the patches we'd like to have still in 7.4,
> but not all of them.
> If you could separate this into two sets, one for 7.4 and one that could
> wait go in 7.5, that'd be appreciated.
>
> Thanks, and apologies again for the delay,
>

Hi Jiri,

It doesn't apply because v1 was already pushed to Linus' tree for 7.4.
What I'll do is post a new series that contains the delta between v1
and v2, plus feedback from Sashiko on v2 rolled in. That whole series
will go towards 7.5 and I'll CC stable for the fixes so they land ASAP
after they get pulled in. LMK of you'd rather go in a different
direction with it.

Thanks,
Derek

> --
> Jiri Kosina
> SUSE Labs
>
