Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796343180;
	b=YHAvvYL8Y168xMDUmDlNEIUW3IVB0I0IwexpoF3juy52AiGyEJVIWAo1joHNHhvtZwmY
	 H3gPwZzbjLeUxv3l9oqrEtboduUL79RLhQt/JGQgYqNnJCfwXQWSJLTNAOz07AI8rZm1a
	 DJMNZm8J74ThIWPvJDK9gmeZyr50F9whrXYgRES0q86Z3nEG3TVuOkDqKODSnUNDLER7d
	 62x3UgvECxIHBngsuWnR7nchQs/p/QIuNyzrOWHZn/yiVIgjATe3UYx1M7y46xyxcyOiB
	 2y7xNQuCKlX87KGPj7RSAnsQkYwM+N0GfA91LScx//gYtAifEp3FHdrtyB51Vapo5jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=s2eB1c1iFK3h1cueD4Ji0CE/odwgD/DwisA903CtA18=;
	b=h2nWOSN51XNn8b7i0tGi9ihDu0QynVdD4F7//ZPdYYkLtL8jraA37wdeO/MInJUgdYLJ
	 O6DDILh8tTAyuQyExRw82aTZoFJSDRaL11asKW5IvcT1jgmNyPQyXye5U7do3qpePJWzF
	 ZHHkXhnv9d4kpf2C13QProSJCrWOKrkS2H/NTFnHqJp330QwSK1bFwmbK+9j1dEcm83iV
	 DTHkQdJGhUWCdqcwfyJ/vbTJqUtcczrqAybReL4RR+xcB/pvmfIuRQlycWBrP2iclmq05
	 CJtt40jCTkp4ecHk1jGhEqpjhXp6C2rcMC6+u77PyyK3VmGGvF44mD0nWVNV4cZF/LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ap02Vsx/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4743606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4743606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap02Vsx/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso201110a91.2
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:12:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796343179; cv=none;
        d=google.com; s=arc-20260327;
        b=p07L8Cqz6DucIsq9w5K+ldggBeu6UGKuL/4OumRp9J1oV6EvkK4B86u5khhCIhIQsf
         JHqJPGckM7kb9VKjC8ceRmH8jAG4jwx4qewFSe3u6y1PX9auGzABU7wTV/nfKkxFYdyR
         w65mbILj5AX+wd1LQ16dib4fAdaO2UcDIKjyCNYWD2k6ijSq9KQWf1qnLUsr90zZj7yL
         a0RWABWsS7ichLN5YdL/cA378pQDBFYYUXsAWeLysYROaIr+jBYbnbCEgkN3mJ7rby8Y
         5aABf7hZCf3q2GgKYHmiEl8fobB2bfY47OshlzyWjGtWDowLdsz5aTe/cAw6lNij91ti
         sTcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s2eB1c1iFK3h1cueD4Ji0CE/odwgD/DwisA903CtA18=;
        fh=pGSas/F9dkDSOSVJDolboUnqdKqMofa/8JOAEuKGXTo=;
        b=Q5jBBv82rXE3eU5yl1n4wmBheHrJgL0eHsVQH5ky53NTEMMO2F2yY4XSnuCbqHVUgC
         vjNaVcsYgvY2/fySkkO6hzFAw5jekzE1WHh9oxRR2/Jo9+Sk0R+vAvAS2abpVKuU+N7H
         OqznZDao0uyNQGZuvgq+qNmyOM0hQizuCKKaH6PckQ1v3u6S0psMRdThp7gA9UXsFSNO
         oYwCUvQD5fBmNKjmeQq464rtFDiPm9XtujFNfOWK2Jtun6rP0yqhddk5E6NRYOspInts
         hmsoD9JlByrgdUHbmV75qaZTol5Yr+bfOOw7KUbjdVtsQeV2WFlkhGpJSGL8ehjygJsr
         +9sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343179; x=1796947979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s2eB1c1iFK3h1cueD4Ji0CE/odwgD/DwisA903CtA18=;
        b=ap02Vsx/Wi6sAo/q8OdIrfrv9aXnEr3kxrbX1nhLaQHS9x6emCauiIUG62UBYGmKbu
         ljqE0oa6mf/jOcDcrbfisey4OXLec3cMYf9fpzpkYV61sPds3jO46HnFAD/Xcf6LDi0c
         qYNC7Jvtyb2P2VjKJd1xrtpdpDzBwJdBV5Xh2ZuPrrXpnPu6OQh7ueVg+PW0yKvu7Qyn
         EUJOCn+VlwhW0l7ir77ibSFkcKUqXfkb4Bm/z2BYPQ9VBC9Qf2a8Yp+iN5cCwKMDyXFS
         uLJUPnwpv6VlUXaIB51yQjyi9QpyRjsr78cpxzx/9iskldlK2MLNdsyLql1HdurH3567
         jRBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343179; x=1796947979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2eB1c1iFK3h1cueD4Ji0CE/odwgD/DwisA903CtA18=;
        b=jXgwYGJSOzF/ia4TBOeagqjsOPf+QB+h64gSZksWysIJ1nJ7KfTrIeOJDFdGpJEp0N
         Yf/jPfxj2RQDpylj2KUjii6Or/ueIeAeGm1CMRCKoqWzfGoJy7Ga+HGeWjrEvV+MwEIQ
         u1F733qKxzK82NZK4fUFyHBROwkWgTrJ56Zn2ftasc9cHGbfcJLvMPJ0toofM5T6RqI/
         2Joyrsr9c2yzW4G1DSUgt0MRNcjD3CzJ9Il+bR7MASaNThR+HMfkLUsFMDYLtp2MCf1E
         hNbPcgJvDLHFB1B/rrNNjq/+odctJJ4YDO7vDQTDd8rNUfvTj7IeAML89O2eeTY33P5A
         +wLg==
X-Gm-Message-State: APuU4Z+PN5bZhh9uvcyn0fNil/w18Q1fvaObBOOlRu1sSf2SQLSqJxIo
	j+hvzlSIA0iEyiJ8t1bBC9xv7h7FURYWv0H3a4lhgTGY4uohtjHePbdd288WJozKLOnQYuy8I3Y
	SWvgNOyl2LYKr5sFGKtKmUneWFsRDfss=
X-Gm-Gg: AZFdTZfCqABZLI7Ze11C/EX5tiCbas22YeYVvvzyJe88iw7X9sd6QWyD32wL51U7+3S
	qwvvyD3bj/wAlqB2RV8YTvKfFmdUlM80kVyEGCqNtx+hOnTuCd9PaAAEyBXSd8iSTl0cJYsm6fc
	LJ1+VlBRXMIPZOHmClyTIOogHyT/lKE16paJiXAKHevCwJ6JDmFHvpqNmgrhU3J9ncxzpuye31b
	J4c3gPqXp9ku986CMuLj98FXzyRtkZHFMtyTEDyGv+zKkirJwbtAbKkpGuTiqPoLWcmtSDlO77u
	0+6jk44RuuugKJBQ3jePpbmOj/caeu8StdIPYnjxsEV9DDLvYRa+/dMTx67EjiOr06vuzY+LkBj
	nAqMkhKdDWrUytmjQfFkqpmhOf5EGkG1TDQWqGQ==
X-Received: by 2002:a17:90b:5808:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b5e06c5e5bmr150828a91.66.1796343178642; Thu, 03 Dec 2026
 16:12:58 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164931.12935-1-kenhou@kenhou.net>
In-Reply-To: <20261201164931.12935-1-kenhou@kenhou.net>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 16:12:47 -0800
X-Gm-Features: Aa3M54r5GS7BbM-zmX-j2rUZDhzB3t9enmRKHgRUOysnS8ZZB3u_HFhiq2bkmpc
Message-ID: <CAFqHKTkPjKAQg6zbgD3zpFAnHc90r_F1KHFBcFnYiuPoX=VXbw@mail.gmail.com>
Subject: Re: [PATCH v4] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: linux-input@vger.kernel.org, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ana Veto <green.koala2979@fastmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:49=E2=80=AFAM Kenhou Iijima <kenhou@kenhou.net> wr=
ote:
>
> On the MSI Claw handhelds (e.g. 0db0:1901), some timeout-0 commands
> answer with more than one generic 0x06 ACK, and neither the count nor
> the timing is fixed:
> - SYNC_TO_ROM (0x22) emits an immediate ACK (~4 ms) plus a flash
>   commit ACK ~515-565 ms later on firmware 2.30, or sometimes only the
>   single ~515-565 ms commit ACK.
> - SWITCH_MODE (0x24) can answer with a second ACK ~15-21 ms after the
>   command (~4-8 ms after the first), though issuing READ_GAMEPAD_MODE
>   immediately afterwards suppresses that second ACK.
> - If a timeout-0 command such as SWITCH_MODE is issued while
>   SYNC_TO_ROM is committing to flash, the MCU queues its 0x06 ACKs
>   behind the flash commit and emits them in a ~16 ms burst right after
>   the commit ACK.
>
> Two bugs occur in CLAW_COMMAND_TYPE_ACK when these delayed 0x06 packets
> arrive after timeout-0 returns:
> 1. waiting_cmd only ignores 0x06 when it equals CLAW_COMMAND_TYPE_NONE.
>    If a delayed 0x06 arrives during a read command (e.g.
>    READ_GAMEPAD_MODE after an RGB update), it completes send_cmd_complete
>    early without parsing the read reply, returning stale cached data.
>    Expected delayed ACKs also emit "Got unexpected ACK from MCU" at
>    dev_warn level.
> 2. If a subsequent WRITE_PROFILE_DATA (0x21) executes inside the delayed
>    ACK window of an earlier SYNC_TO_ROM, SWITCH_MODE, or post-commit
>    queued ACK burst, the leftover 0x06 matches waiting_cmd =3D=3D
>    WRITE_PROFILE_DATA and completes the new write prematurely.
>
> Fix both parts without relying on fragile ACK counting:
> - Complete send_cmd_complete on a generic 0x06 ACK only while
>   waiting_cmd =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA, and downgrade
>   leftover 0x06 messages to dev_dbg including waiting_cmd.
> - Track a unified 35 ms 0x06 quiet window (ack_quiet_until) for
>   non-SYNC_TO_ROM timeout-0 commands inside cfg_mutex, and track the
>   SYNC_TO_ROM commit window (700 ms fallback, 100 ms minimum commit
>   threshold) outside cfg_mutex via rom_sync_complete, clearing both on
>   remove and suspend. Wait for active windows only before issuing
>   WRITE_PROFILE_DATA (serialized with SYNC_TO_ROM by rom_mutex) so reads
>   and SWITCH_MODE stay unblocked. When a commit-window 0x06 arrives
>   outside an active TX quiet window, complete rom_sync_complete early and
>   open a 35 ms quiet window to absorb any queued timeout-0 ACK burst.
>
> Note that back-to-back WRITE_PROFILE_DATA stores after SYNC_TO_ROM now
> wait up to ~515-565 ms (700 ms fallback) for the flash commit window to
> settle instead of risking premature completion; reads and mode switches
> are not delayed and no writes are dropped.
>
> Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
> Reported-by: Derek J. Clark <derekjohn.clark@gmail.com>
> Closes: https://lore.kernel.org/r/20261201012506.2313913-1-derekjohn.clar=
k@gmail.com
> Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
> ---
> Changes in v4:
> - Replace the waiting_cmd-only guard from v3 with delayed-0x06 ACK
>   window tracking (unified 35 ms ack_quiet_until inside cfg_mutex plus
>   SYNC_TO_ROM commit window via rom_sync_complete outside cfg_mutex),
>   draining active windows only before WRITE_PROFILE_DATA so reads and
>   SWITCH_MODE stay unblocked.
> - Clear active windows on remove and suspend, and document the
>   rom_mutex serialization invariant with lockdep_assert_held().
> - Tested Derek's late_acks counter proposal on a Claw 8 AI+ (fw 2.30)
>   with all userspace daemons stopped; it hit -EBUSY because firmware
>   emits a variable number of 0x06 ACKs and a pending counter consumes
>   a subsequent write's own immediate ACK before the delayed ACK arrives.
> - Credit Derek J. Clark with Reported-by and Closes for identifying the
>   WRITE_PROFILE_DATA window race.
>  drivers/hid/hid-msi.c | 149 +++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 147 insertions(+), 2 deletions(-)

Hi Kenhou,

From my local testing I think waiting on time is the right idea. Below
is what I found on my Claw A8, running firmware 3.13 vs. your 2.30. I
tested with my series applied, which moves all SYNC_TO_ROM calls to a
single apply attribute. I'll post it right after this message goes live
so you can do the same comparison. Your changes don't apply cleanly on
top of it, so we'll need to figure out the best apply order. I lean
towards rebasing my series on top of your patch since it has been in
flight longer, or I can carry yours in my series so they land together.

- A SYNC_TO_ROM is answered once, about 560 to 566 ms later. I never
  see the first reply you get at 4 ms on 2.30. Your 100 ms and 700 ms
  values still work here.

- Three SYNC_TO_ROMs sent 250 ms apart get one reply between them, and
  sent 560 ms apart they get three, so there is no way to tell how
  many SYNC_TO_ROMs went into one write.

- A mode switch is answered twice, at 13.5 and 21.5 ms, which is close
  to your 15 to 21 ms.

Three things I would change before v5:

- The Sashiko finding. Read jiffies once and keep it in a local
  variable in claw_ack_window_remaining(). The failure case sleeps for
  a very long time while holding cfg_mutex or rom_mutex.

- The wait for the quiet window happens with cfg_mutex held, so a
  reader has to wait behind it for up to 35 ms. Move that wait before
  the lock, or say in the commit message that reads can wait.

- The wait for a SYNC_TO_ROM happens while the write holds rom_mutex,
  which is what your own lockdep_assert_held asks for. Upstream
  claw_suspend() takes no lock at all, so nothing blocks there today.
  With my series applied it takes rom_mutex first, so suspend waits
  behind that window before it reaches your clear. Clearing your state
  before it takes the lock lets the write finish and lets suspend go.

One thing to keep in mind. Any reply after your 100 ms mark counts as
the SYNC_TO_ROM finishing, and every reply looks the same, so a reply
from another command can finish it early and the real one then arrives
with nobody listening. I don't think we can do better than that without
a firmware change.

Thanks,
Derek

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 23d731f700..9614f708b1 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c
> @@ -21,6 +21,7 @@
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/hid.h>
> +#include <linux/jiffies.h>
>  #include <linux/kobject.h>
>  #include <linux/led-class-multicolor.h>
>  #include <linux/leds.h>
> @@ -339,6 +340,12 @@ struct claw_drvdata {
>         spinlock_t profile_lock; /* Lock for profile_pending read/write *=
/
>         struct hid_device *hdev;
>         bool orphan_ack_pending;
> +       struct completion rom_sync_complete;
> +       unsigned long rom_sync_min_ack; /* earliest jiffies for commit AC=
K */
> +       unsigned long rom_sync_until; /* SYNC_TO_ROM delayed ACK deadline=
 */
> +       unsigned long ack_quiet_until; /* quiet deadline before profile w=
rite */
> +       bool rom_sync_pending; /* guarded by cmd_lock */
> +       bool ack_quiet_pending; /* guarded by cmd_lock */
>         struct mutex cfg_mutex; /* mutex for synchronous data */
>         struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
>         spinlock_t cmd_lock; /* Lock for cmd data read/write */
> @@ -486,6 +493,30 @@ static int claw_profile_event(struct claw_drvdata *d=
rvdata, struct claw_command_
>         return 0;
>  }
>
> +static unsigned long claw_ack_window_remaining(struct claw_drvdata *drvd=
ata,
> +                                              bool *pending, unsigned lo=
ng until)
> +{
> +       lockdep_assert_held(&drvdata->cmd_lock);
> +
> +       if (!*pending)
> +               return 0;
> +
> +       if (time_before(jiffies, until))
> +               return until - jiffies;
> +
> +       *pending =3D false;
> +       return 0;
> +}
> +
> +static void claw_clear_ack_windows(struct claw_drvdata *drvdata)
> +{
> +       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
> +               drvdata->rom_sync_pending =3D false;
> +               drvdata->ack_quiet_pending =3D false;
> +               complete_all(&drvdata->rom_sync_complete);
> +       }
> +}
> +
>  static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_repor=
t *report,
>                           u8 *data, int size)
>  {
> @@ -525,14 +556,43 @@ static int claw_raw_event(struct claw_drvdata *drvd=
ata, struct hid_report *repor
>
>                 break;
>         case CLAW_COMMAND_TYPE_ACK:
> +               /*
> +                * SYNC_TO_ROM can emit an immediate ACK (~4 ms) and a fl=
ash
> +                * commit ACK (~515-565 ms), or only the commit ACK. Once=
 a
> +                * commit-window 0x06 arrives outside an active TX quiet
> +                * window, mark the ROM sync settled and open a 35 ms qui=
et
> +                * window to absorb any timeout-0 ACKs (e.g. SWITCH_MODE)
> +                * that the MCU queued behind the flash commit.
> +                */
> +               if (!claw_ack_window_remaining(drvdata,
> +                                              &drvdata->ack_quiet_pendin=
g,
> +                                              drvdata->ack_quiet_until) =
&&
> +                   drvdata->rom_sync_pending &&
> +                   time_after_eq(jiffies, drvdata->rom_sync_min_ack)) {
> +                       drvdata->rom_sync_pending =3D false;
> +                       drvdata->ack_quiet_until =3D jiffies + msecs_to_j=
iffies(35) + 1;
> +                       drvdata->ack_quiet_pending =3D true;
> +                       complete_all(&drvdata->rom_sync_complete);
> +               }
> +
>                 if (drvdata->orphan_ack_pending) {
>                         drvdata->orphan_ack_pending =3D false;
>                         complete(&drvdata->orphan_ack_complete);
>                         break;
>                 }
>
> -               if (drvdata->waiting_cmd =3D=3D CLAW_COMMAND_TYPE_NONE) {
> -                       dev_warn(&drvdata->hdev->dev, "Got unexpected ACK=
 from MCU, ignoring\n");
> +               if (drvdata->waiting_cmd !=3D CLAW_COMMAND_TYPE_WRITE_PRO=
FILE_DATA) {
> +                       /*
> +                        * Only WRITE_PROFILE_DATA waits for a generic 0x=
06 ACK;
> +                        * reads wait for their own ACK command type. Del=
ayed
> +                        * 0x06 ACKs from SYNC_TO_ROM (~515-565 ms) or
> +                        * SWITCH_MODE (~15-21 ms) arrive after timeout-0
> +                        * returns and must not complete an in-flight rea=
d
> +                        * early.
> +                        */
> +                       dev_dbg(&drvdata->hdev->dev,
> +                               "Got unexpected ACK from MCU, ignoring (w=
aiting CMD: %x)\n",
> +                               drvdata->waiting_cmd);
>                         break;
>                 }
>
> @@ -585,6 +645,27 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>                         drvdata->orphan_ack_pending =3D false;
>         }
>
> +       /*
> +        * Drain any 35 ms 0x06 quiet window (from a non-sync timeout-0 c=
ommand
> +        * such as SWITCH_MODE/RESET_DEVICE, or right after a SYNC_TO_ROM
> +        * commit ACK when queued timeout-0 ACKs may burst) before sendin=
g
> +        * WRITE_PROFILE_DATA so a leftover 0x06 cannot complete it early=
.
> +        */
> +       if (index =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
> +               for (;;) {
> +                       unsigned long remaining;
> +
> +                       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock=
)
> +                               remaining =3D claw_ack_window_remaining(d=
rvdata,
> +                                                                     &dr=
vdata->ack_quiet_pending,
> +                                                                     drv=
data->ack_quiet_until);
> +                       if (!remaining)
> +                               break;
> +                       if (msleep_interruptible(jiffies_to_msecs(remaini=
ng) + 1))
> +                               return -ERESTARTSYS;
> +               }
> +       }
> +
>         if (header_size + len > CLAW_PACKET_SIZE)
>                 return -EINVAL;
>
> @@ -604,9 +685,20 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>                         drvdata->waiting_cmd =3D index;
>                         drvdata->cmd_status =3D -ETIMEDOUT;
>                 } else {
> +                       unsigned long now =3D jiffies;
> +
>                         reinit_completion(&drvdata->orphan_ack_complete);
>                         drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
>                         drvdata->orphan_ack_pending =3D true;
> +                       if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
> +                               reinit_completion(&drvdata->rom_sync_comp=
lete);
> +                               drvdata->rom_sync_min_ack =3D now + msecs=
_to_jiffies(100);
> +                               drvdata->rom_sync_until =3D now + msecs_t=
o_jiffies(700) + 1;
> +                               drvdata->rom_sync_pending =3D true;
> +                       } else {
> +                               drvdata->ack_quiet_until =3D now + msecs_=
to_jiffies(35) + 1;
> +                               drvdata->ack_quiet_pending =3D true;
> +                       }
>                 }
>         }
>
> @@ -640,6 +732,10 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>         scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
>                 drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
>                 drvdata->orphan_ack_pending =3D false;
> +               if (!timeout && index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_RO=
M) {
> +                       drvdata->rom_sync_pending =3D false;
> +                       complete_all(&drvdata->rom_sync_complete);
> +               }
>         }
>         return ret;
>  }
> @@ -649,6 +745,47 @@ static int claw_hw_output_report(struct hid_device *=
hdev, u8 index, u8 *data,
>  {
>         struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
>
> +       if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM)
> +               lockdep_assert_held(&drvdata->rom_mutex);
> +
> +       /*
> +        * Wait outside cfg_mutex for any pending SYNC_TO_ROM flash-commi=
t ACK
> +        * window to settle before issuing WRITE_PROFILE_DATA, so reads a=
nd
> +        * mode switches stay unblocked and a delayed ~515-565 ms 0x06 ca=
nnot
> +        * complete WRITE_PROFILE_DATA early. Callers of WRITE_PROFILE_DA=
TA
> +        * and SYNC_TO_ROM hold rom_mutex, so no new SYNC_TO_ROM can re-a=
rm
> +        * rom_sync_complete while waiting here.
> +        */
> +       if (index =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
> +               unsigned long remaining;
> +
> +               lockdep_assert_held(&drvdata->rom_mutex);
> +
> +               scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
> +                       remaining =3D claw_ack_window_remaining(drvdata,
> +                                                             &drvdata->r=
om_sync_pending,
> +                                                             drvdata->ro=
m_sync_until);
> +
> +               if (remaining) {
> +                       struct completion *sync =3D &drvdata->rom_sync_co=
mplete;
> +                       long wret;
> +
> +                       wret =3D wait_for_completion_interruptible_timeou=
t(sync, remaining);
> +                       if (wret < 0)
> +                               return wret;
> +
> +                       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock=
) {
> +                               if (wret =3D=3D 0 ||
> +                                   !claw_ack_window_remaining(drvdata,
> +                                                              &drvdata->=
rom_sync_pending,
> +                                                              drvdata->r=
om_sync_until)) {
> +                                       drvdata->rom_sync_pending =3D fal=
se;
> +                                       complete_all(sync);
> +                               }
> +                       }
> +               }
> +       }
> +
>         guard(mutex)(&drvdata->cfg_mutex);
>         return __claw_hw_output_report(hdev, index, data, len, timeout);
>  }
> @@ -1868,6 +2005,8 @@ static int claw_probe(struct hid_device *hdev, u8 e=
p)
>         spin_lock_init(&drvdata->rumble_lock);
>         init_completion(&drvdata->orphan_ack_complete);
>         init_completion(&drvdata->send_cmd_complete);
> +       init_completion(&drvdata->rom_sync_complete);
> +       complete_all(&drvdata->rom_sync_complete);
>         INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
>         INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
>         INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
> @@ -1946,6 +2085,8 @@ static void claw_remove(struct hid_device *hdev)
>                 smp_store_release(&drvdata->rgb_registered, false);
>         }
>
> +       claw_clear_ack_windows(drvdata);
> +
>         if (gp_registered)
>                 device_remove_group(&hdev->dev, &claw_gamepad_attr_group)=
;
>
> @@ -2016,6 +2157,10 @@ static int claw_suspend(struct hid_device *hdev)
>         cancel_delayed_work_sync(&drvdata->cfg_setup);
>         cancel_delayed_work_sync(&drvdata->rgb_queue);
>
> +       /* Delayed ACKs across suspend will not arrive after resume. */
> +       scoped_guard(mutex, &drvdata->cfg_mutex)
> +               claw_clear_ack_windows(drvdata);
> +
>         return 0;
>  }
>
> --
> 2.54.0
>
