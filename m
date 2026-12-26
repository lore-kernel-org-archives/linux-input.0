Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798250607;
	b=JsOJbg239ZjZ6sg9Y5pMZWqwjP5C3ALvHH3W4EfmWLW37tkXSxFXOYqzB74QYoXI+ImB
	 5sod0oeWdZudXjoDivbPBjujWrpthqcnn+H/Qs/oFMPmXZEGmYKqOC8eVCSTLtZBtpqvG
	 DqU5m/eA1J14UtOe3BDHi3d0fHXURqUzyArJ3SPinSzFwTddL8kmbw2VVHFGGQtrU27kT
	 E2TsSW1MPHsXy7cSLX5rcWrHQ6Idh3n6dgAYggPLRZfLVTyis3wFD8DTioAvkiK3CKCCX
	 T53M1P6rHsR/2vTb7ZVCFYiHCqC/wt5JULTvOa8KDL4O3Nnq6VOI69/cBVRo6DuOKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798250607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=SOQ2V2VZiVF9WNvSFH8U+F2mN3nrN9hcCeSqsDKuPLE=;
	b=BW9EnJW0SFe80whUYddoIMYu0mEryOxJupxflCQ0Y5W5RgiOlQ+CgSZlTHpKmvWUSotl
	 53/uOlFRZRyAEk5yuMprAW7mnppQqjng+LBaj0QGPo+oGHJdFbKQKXs90rk7hdxBvIfT1
	 JvgZxkrGJ3MseLtSw6jpcnz1LTlekdZgw53Y+jMhqz8gh1TtIt0PpwkeVrUHMHbCJliE5
	 5Nb3H0P4My3snjwKWParoUYzBDa4tLe2NuWwa6MZJSE2trOhUnKGCv6IfQcgy5Cgo70vt
	 dkyn2w3rcmrPoM9rPs2lwpPIYG/Rb9mTjZ0qMAyj19vFkBZlVdJrI5Sbfj3WaCrgutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dizScUNG;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EFCC9606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dizScUNG
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4156535c88.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798250606; x=1798855406; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOQ2V2VZiVF9WNvSFH8U+F2mN3nrN9hcCeSqsDKuPLE=;
        b=dizScUNGtwBDqSlXimRDHK6QAfpSEN/bTKIc2LR+7Xu4RQCDf2C1ZiQeH7zqf9Fzc9
         kw31bW9SurFtdD6fDfOh8aJUZaEsxB1obdD8ewSGS658SjiRqG+y1EXIh0RRdQy2FuOI
         mrDn7i7cx6eR6YH4bO1nK1wKc2GYiI56w9X/LjZ4NkffxskKxYMfBlihBbvUuZa0Cq6C
         N1Uvto0w5BaBTUBHkrBU0hNkQo6Xf/ti3JHka9yjyvsQgzPX7CKaiTEffsOO2Fq3HvFW
         nE9+bfUCt4rBmcecy+DyL9VH+Uf4pnRlvmEewFOxnAlIV9v+Zl88njrUa4KV2ejCnfWE
         02dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798250606; x=1798855406;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SOQ2V2VZiVF9WNvSFH8U+F2mN3nrN9hcCeSqsDKuPLE=;
        b=y/uwY+8/PSDox0tn4XRjzafJ/wVb7vLpD+8rWp6D03nhJL76efUQqxyJNoHdr8Z2CA
         upD+J6aq8qqA4qlqyk41s3HOUWw3ABEaDFcZwQ5e2N+xGBWr0khM+B95apc9PJysByqy
         ZedWiqqag1G2Ti4dNUGEb3yk4uEKMA7AutVVN64JQDPXRbWFo8ypSnNzU/JYGgmn2jh2
         oZ4bjjQMsXnpXVwMThWs59CcCeQFrVxrNLLiFb4o9vpAtoaHag+Ie8Z+1DCy4in4qm6v
         HOKtc3g1ok4pYQvnSNDv50Gy87GTwvw18XmF1zGIxYux++mPhgqyMffRUP/Om+LW5v4e
         +TFg==
X-Forwarded-Encrypted: i=1; AL+hErFEx+QSoYRrMtoBsjQWvfGLG4sjsgm+6ABAZAUtv8QJ8L46nHJyAnQWHSUu+8juDNbl8UOHq5e9ezI0oQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uERvRBcpLH6ygZNKQPuPbE5C1VDX4cG7FjNKo6NfRxFgRFTYvam
	/b5DFtIGec8SbqeKP277hxQRux4emLMPY1yhga0gpVgEs9leQVA+Ltyj
X-Gm-Gg: AZFdTZf0NPvwMBSk5bIQaBZjQIDvF5XYOrqDdxoqBeS8RWlku4hUTCm+MCwaN+AaT92
	X5LuDehDi/wTqcrcJgUumS/FRJVbvcnJLU4MQkzecKR3ZytwcUwLoRdFEevD88/ooJ3WetjwoVt
	SAU4ieXKb3X/3vN+Qu/36yJGikspE1HhgvWa+DtUKrlxF/VZNFYiKPw5Dfw5CW1ipe7bm5ZDdm8
	GcFr5XMcx2NnoI7LrzBdDl36A1hDkMPz4RDBmkU78Kb7Xth8MVFDaHl2r28NvzsRD0kCJ3Ubfcz
	iaXowIduNkvIjPaR+FZrqkWG+Z3CqSF0qGVkeAnh6RbtY1cvsrXyOKxWYC04EbuUAgrrmmyAVLJ
	4emIEdN0QvLn/p0uITqnMN/gQ9ZNAz2wgjTxurMX8c8oaN6Yv9A0bXqi3/YDNnpF4ji4fMUF6rw
	YWgNWkZEg0IrHRKiRG7Gg4L6N5IwQ7Vw64r5BykCRPsUIim0Elmb1GyFC19tvf12SCbPSXtJYU2
	Z6bgEPjRpJK0h5abyACnycezjI60K1quV9aQ47wYAMyBsObOFfc3kxUsHUMcySzUjAcBP1N3Oxp
	X2TOzyvCTdExQP2doAlmK5SWjy5nefbFDUOFYPuoydVLKZ4DdFqxXYs0JxVyYb/lrpl8ISxQsvj
	CNCWcthKHeagq3Vapmr2SRBkP2BG/Q/lWHI0=
X-Received: by 2002:a05:701a:cc83:20b0:1bb:cd1b:cee with SMTP id a92af1059eb24-1c9b81887edmr12024175c88.16.1798250605925;
        Fri, 25 Dec 2026 18:03:25 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm62853681c88.6.2026.12.25.18.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:03:25 -0800 (PST)
Date: Fri, 25 Dec 2026 18:03:24 -0800
Message-ID: <0e35a9d7aecdae580d4469d5334eb059@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com> <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com> <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com> <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com> <9e19c0580e8466a7b4a8130661c6e605@gmail.com> <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Dec 25, 2026 at 01:07:46PM +0200, naor livne wrote:
> Setting and clearing nosleep on a good load
> -------------------------------------------
> To test this directly, I used the driver without your patch and only
> loads that started out good. I tapped six times, then the script set
> nosleep for 3 seconds and cleared it again, or did nothing, and I tapped
> six more times. I didn't know which one it was:
>
>                                        before      after
>   nosleep set and cleared              6 of 6      0 of 6
>                                        5 of 6      1 of 6
>                                        6 of 6      0 of 6
>   left alone                           6 of 6      6 of 6
>                                        6 of 6      6 of 6
>                                        6 of 6      6 of 6
>   set and cleared, doze_holdoff=10     6 of 6      6 of 6
>                                        6 of 6      6 of 6
...
> Setting doze_holdoff to 10 while the driver loads, and leaving it there,
> has worked on every load so far: 20 of 20, including the two above where
> nosleep was set and cleared. Would setting power_management.doze_holdoff
> for this touchpad be acceptable? I'm happy to test a patch, or to send
> one myself if you prefer.

Sorry for making you run so many tests, I would really like to get
InterTouch working instead of simply reverting the commit.

Before adding a quirk, could you please try the 2-line patch below with
your nosleep toggle test? Even when platform data does not override
doze_holdoff, rmi_f01_config() still writes the 0 it read back to the
doze_holdoff register during probe, which can overwrite
firmware-internal holdoff state with 0. If skipping that write keeps
taps working across the nosleep toggle, we can fix rmi_f01.c directly.

If clearing nosleep still breaks it, then setting
power_management.doze_holdoff = 10 for board_id 3471 (covering LEN205b,
LEN2068, LEN2072, and LEN2073) looks like the right fix. Feel free to
send a patch, or I can put one together depending on the result.

Thanks.

-- 
Dmitry

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
 		}
 	}
 
-	if (f01->properties.has_adjustable_doze_holdoff) {
+	if (f01->properties.has_adjustable_doze_holdoff &&
+	    f01->device_control.doze_holdoff) {
 		error = rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
 				  f01->device_control.doze_holdoff);
 		if (error) {
