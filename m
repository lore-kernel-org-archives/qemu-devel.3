Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F20606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYTVyXkE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xateK-0003o2-VH; Tue, 08 Dec 2026 06:46:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xateJ-0003kc-Dl
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 06:46:23 -0500
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xate6-0007EY-IX
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 06:46:13 -0500
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c52640e8b95so597310666b.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 03:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796730367; x=1797335167; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=D5aLayiJE103KIaY91+L3d3+dzEFQQkpyxuhm/0sH8M=;
 b=OYTVyXkE6OBSlrMMPIn8IfM4V+gqyIhA5sWr+/rXqE+KvaH99c+Gys8hbh+KVldDxU
 +NJkT9IT6qYMoEIQ/ZKmXTg9fSeqlwue4nxbvvNDI4pq3jDvlfa3sVm6s5UaqBHbMbAU
 dHx5Cgll4Kak3P6KXa21qJVBqPe6AGSCWDZ8Yc3c1FSAfsfCl0vj7y3VXMmozlyZE8Ug
 FAt085g4Ccp+gv5wZCI5H8bH0tD/3qhXL0mUt9c0hF6O93C0+cIiir20V85laTKbQJOj
 GIR0k2oCXoHRIyv1U6wOhOK0mFs7HmDOb1Rw/GNWWvVsQCfj4mpTb8awqGkReLk5oR3A
 nGXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796730367; x=1797335167;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D5aLayiJE103KIaY91+L3d3+dzEFQQkpyxuhm/0sH8M=;
 b=e1qrlDen/JmXqfiShh8ho/A5/OYMgSeft694P4ebZJjEwkDkRPn9sKEB9SxHZAD3if
 6EjXFSD76wzU9m0Q3uEChU7YQEqSZmN4VPLWMS6Ow8Un+abLgzljDbXbOFSM/wHw3vZH
 QtPi4uiG4+aemxZUYswny+A/YuZepqd+rMUjw8qftfHHfJiLVirifVM8rY7YtJXwANIj
 bhcUjZDrqnxstYLn3ifYogeEv9u00qIrw2YGfkQyJbEWF+aFZ1t/uxNVo4jGDZ7EoFOb
 d+z4VJ1mYVVSg6MmMkJ5EculJ2MuO1qFUHmZEj0+Ivxc+wqkofrIKh9rFXXQgh9en4WO
 ngvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErECj8jw/dEN+i7wUJ7TJ5f6mf17DdNOkWWqByFwgzxnkDxaLEFiiGgUD0Bltid/FACjNs1om23YRFXI@nongnu.org
X-Gm-Message-State: AB4q+uER96RcWaNSCxfDe63H0skq3W2Z+QKihq66Aw6db2deKwLYL1UI
 D/qaeU7HbnSHf3HxgH5qU46u89Dy6X0q7XxMDfhssP/iSZsDmANuge4F6cfjeQ==
X-Gm-Gg: AZFdTZc1kYS/qtJYlh6A6d7tZQhbsHdoC9UBtgMc6M3biZE3njJbEzsw8n46rAcvo7B
 2mQXnaaHf95hOtT5TRbBgqnO1apvoAbwJNBNcYdCoWXnlcplHgdEJNLye8mXdZZcenRUQ05EppF
 xbzc4IVQQnpJB1M8K1QnXkqeXApVXXKSeTSbm9UH8FGmwTv9pJoo8Dw/2LKMbScA4fvrPG3GoZ+
 PKPE6e1ryDgOccRGrK9/WA7BqYovm5fBKE/dEsmwLaCabe5eAGGVHb1cVc6AM0GlDvHrUEqlKEo
 F+cTSxSPmV4EXhzVSG/Ldg6/dAC2t1prk00a/1SNnNTpTMUi011+VwTBUtn09TX/zkEN3+iMcm2
 9MGSMLt/2p01AfVSOawoYkvYgG6asMYyYpangs/URyiUJnzjLzhYxzCrIiMEvkcqcKDQb1F+2PW
 n2AF8z9oyvabtMqJ/FeYdMwivJ1cdKADh9Lk7Ecxu94gbNT2cVrbKJpOFKK8h1K38asz54JBp75
 e38C3qe9be0kWcdCRX05d7hTz3kCzqTU/Bs2C2ueqGkmbv6fhsheg9t6MvO8e0qdwiV5KwY8KoR
 VoiapxFDqxMrXXdFOs+cIs/JqdfmTlPyR3VVeR+GQ+60oRxCtmDHsmryTnT22PCWhs2E9ZGp7o8
 3eHuH+adOiOPorYaL0XOXKo5J3poVg5j69/fOmRUP
X-Received: by 2002:a17:907:7b89:b0:c52:1f8a:6597 with SMTP id
 a640c23a62f3a-c52619f69demr890139366b.4.1796730367144; 
 Tue, 08 Dec 2026 03:46:07 -0800 (PST)
Received: from smtpclient.apple (088156177242.warszawa.vectranet.pl.
 [88.156.177.242]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b37fbc0sm519868466b.21.2026.12.08.03.46.06
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 08 Dec 2026 03:46:06 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] target/sparc: implement TTE page-size for 32M/256M
 pages
From: Dmitry Pimenov <sun4qemu@gmail.com>
In-Reply-To: <139ef7d4-6e28-44db-8ab7-92e62cde80f5@ilande.co.uk>
Date: Tue, 8 Dec 2026 12:45:55 +0100
Cc: Artyom Tarasenko <atar4qemu@gmail.com>,
 qemu-devel@nongnu.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <8C08D109-2F70-4D59-AB10-ABD61D7510B4@gmail.com>
References: <20260918105705.433093-1-sun4qemu@gmail.com>
 <ebea4a0e-3a70-4f6a-bd4e-0ab80f810e31@ilande.co.uk>
 <CAAM0arPaue5A331c7MSd_Z-C+tTZbNQes-9T-dX0Vmu8vmQyDQ@mail.gmail.com>
 <139ef7d4-6e28-44db-8ab7-92e62cde80f5@ilande.co.uk>
To: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=sun4qemu@gmail.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark, is v2 ready to be queued or do we need it to be reposted with =
the new=20
"AI-used-for: code" per the merge 58dc458073 ?=20

=
https://gitlab.com/qemu-project/qemu/-/commit/58dc458073212c91df22d294a3c8=
46b7f10818d5
https://www.qemu.org/docs/master/devel/llm-usage.html#llm-usage

Regards, Dmitry.

> On 22 Oct 2026, at 22:23, Mark Cave-Ayland =
<mark.cave-ayland@ilande.co.uk> wrote:
>=20
> On 18/10/2026 12:03, Artyom Tarasenko wrote:
>=20
>> Hi Mark,
>> =D0=B2=D1=81, 18 =D0=BE=D0=BA=D1=82. 2026 =D0=B3., 11:23 Mark =
Cave-Ayland <mark.cave-ayland@ilande.co.uk =
<mailto:mark.cave-ayland@ilande.co.uk>>:
>>    On 18/09/2026 11:57, dpim wrote:
>>     > Currently, the TTE's page-size field, Size, is 2 bits wide:
>>     >
>>     >      #define TTE_PGSIZE(tte)     (((tte) >> 61) & 3ULL)
>>     >
>>     > That is the TTE of every UltraSPARC before UltraSPARC IV+.
>>     > The JPS1 implementation supplements for UltraSPARC III and IV+
>>     > describe the TTE word in tables F-1 and F-1-4 respectively, and =
differ
>>     > in one bit:
>>     > Before IV+ bit 48 is reserved and reads as 0, Size is 2 bits at =
62:61;
>>     > On IV+ bit 48 is Size<2>, which "is the most significant bit of =
the
>>     > page size and is concatenated with bits <62:61>"
>>     > On T1 the same split exists, szl at 62:61 and szh at 48 (T1 =
Supplement,
>>     > sec. 13.1.2).
>>     >
>>     > QEMU models parts on both sides of that change (UltraSPARC =
III/IIIi/IV,
>>     > IV+, T1, T2) with the III layout: Size<2> was never =
implemented.
>>     > Bit 48 gets lost in more than one place:
>>     >
>>     > On sun4u the raw TTE word is stored as the guest wrote it, bit =
48
>>     > included, but TTE_PGSIZE() only reads bits 62:61: the bit =
survives in
>>     > the TLB, it is just never decoded.
>>     >
>>     > On sun4v, sun4v_tte_to_sun4u() converts the incoming three-bit =
code
>>     > (cpu.h defines TTE_PGSIZE_UA2005() for it, unused until now) =
but masked
>>     > it to two:
>>     >
>>     >      sun4u_tte |=3D (sun4v_tte & 3ULL) << 61; /* TTE_PGSIZE */
>>     >
>>     > so the third bit was dropped before it was stored.
>>     >
>>     > demap_tlb() duplicates the same 2-bit math instead of calling
>>     > TTE_PGSIZE(), so it misses bit 48 too, for a TTE from either =
origin.
>>     >
>>     > Either way 256M decodes as 64K and 32M as 8K; the guest faults =
on the
>>     > first access past the truncated entry.
>>     >
>>     > This patch implements Size<2> at bit 48, where the hardware =
keeps it.
>>     >
>>     > TTE_PGSIZE() now reads bit 48 as the high bit; on parts that =
keep bit
>>     > 48 reserved it reads as zero, so they decode as before.
>>     > sun4v_tte_to_sun4u() stores the full three-bit code, and =
demap_tlb()
>>     > now calls TTE_PGSIZE() instead of its own copy. dump_mmu() =
gains 32M
>>     > and 256M labels.
>>     >
>>     > Link: =
https://lore.kernel.org/qemu-devel/20260727233646.332875-1-
>>    sun4qemu@gmail.com/ =
<https://lore.kernel.org/qemu-devel/20260727233646.332875-1-
>>    sun4qemu@gmail.com/>
>>     > AI-used-for: code, analysis
>>     > Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com =
<mailto:sun4qemu@gmail.com>>
>>     > ---
>>     > v2: described behaviour across sun4u/sun4v instead of the sun4v
>>     > conversion; no functional change. QEMU_BUILD_BUG_ON and =
comments in
>>     > cpu.h/ldst_helper.c are dropped.
>>     >
>>     > This email's text -- beyond the code and analysis the trailer =
above
>>     > covers -- also had AI involvement: current policy (AGENTS.md)
>>     > declines AI-derived content outright, and even the =
not-yet-merged
>>     > llm-usage.rst RFC would require it to be human-written =
regardless of
>>     > any trailer. Sending as-is rather than silently -- happy to =
hear if
>>     > that's not acceptable here.
>>     >
>>     > Happy to run more tests or provide more evidence if this isn't =
enough.
>>     >
>>     > Guest is OpenSolaris snv_134 (osol-dev-134-ai-sparc.iso). =
Firmware is
>>     > the S10image/ set from OpenSPARCT1_Arch.1.5.tar.bz2, which
>>     > docs/system/target-sparc64.rst names for this machine, except =
the
>>     > MD/hv-config pair (1up-md.bin, 1up-hv.bin), from the repo =
below. The
>>     > archive's own config only boots disk.s10hw2, capped at 4M =
pages.
>>     >
>>     > Observed on upstream 5f664cd37a, with and without this patch -- =
same
>>     > guest, firmware and RAM, plain `boot` at the `ok` prompt =
(occasionally
>>     > hits an unrelated, pre-existing trap in OBP's loader phase =
before the
>>     > kernel runs):
>>     >
>>     >    pristine: hangs after "Loading: =
/platform/sun4v/kernel/sparcv9/unix";
>>     >              "info tlb" shows no 32M or 256M entry.
>>     >    patched:  boots to "Enter user name for system maintenance";
>>     >              "info tlb" shows 256M entries, e.g.
>>     >              [17] VA: 600108b8000, PA: 140000000, 256M, priv, =
RW, ...
>>     >    Full info tlb dumps:
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/logs/pristine-plain-boot-tlb.txt =
<https://github.com/
>>    =
unix0cc/qemu-experimental-patches/blob/967a037/verification/0002-tte-size2=
/logs/
>>    pristine-plain-boot-tlb.txt>
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/logs/patched-plain-boot-tlb.txt =
<https://github.com/
>>    =
unix0cc/qemu-experimental-patches/blob/967a037/verification/0002-tte-size2=
/logs/
>>    patched-plain-boot-tlb.txt>
>>     >
>>     > The reproduction as a script, verify.sh (fetches firmware, MD =
and
>>     > ISO, checks their hashes, boots):
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/verify.sh =
<https://github.com/unix0cc/qemu-
>>    =
experimental-patches/blob/967a037/verification/0002-tte-size2/verify.sh>
>>     >
>>     > On sun4u the pre-extension page sizes are verified by
>>     > make check-qtest-sparc64 and make check-functional-sparc64 =
(sun4u,
>>     > tuxrun, migration), which pass on the patched build with logs:
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/check-qtest-sparc64.log =
<https://github.com/unix0cc/
>>    =
qemu-experimental-patches/blob/967a037/verification/0002-tte-size2/check-q=
test-
>>    sparc64.log>
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/check-functional-sparc64.log =
<https://github.com/
>>    =
unix0cc/qemu-experimental-patches/blob/967a037/verification/0002-tte-size2=
/check-
>>    functional-sparc64.log>
>>     > To check whether
>>     > Size<2> is exercised at all, I added a temporary log in
>>     > replace_tlb_entry() and ran both suites again: zero hits, as =
expected
>>     > -- IIi predates IV+ and doesn't implement Size<2>, so the guest
>>     > running under it never sets bit 48. Result:
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/sun4u-bit48-probe/RESULT =
<https://github.com/unix0cc/
>>    =
qemu-experimental-patches/blob/967a037/verification/0002-tte-size2/sun4u-b=
it48-
>>    probe/RESULT>
>>     > Probe and logs:
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/tree/967a037/
>>    verification/0002-tte-size2/sun4u-bit48-probe/ =
<https://github.com/unix0cc/qemu-
>>    =
experimental-patches/tree/967a037/verification/0002-tte-size2/sun4u-bit48-=
probe/>
>>     > 32M/256M on sun4u stays untested by this suite; that would need =
a guest
>>     > running under Sun-UltraSparc-IV-plus.
>>     >
>>     > Overview of everything above (scripts, logs, README):
>>     > =
https://github.com/unix0cc/qemu-experimental-patches/blob/967a037/
>>    verification/0002-tte-size2/README =
<https://github.com/unix0cc/qemu-experimental-
>>    patches/blob/967a037/verification/0002-tte-size2/README>
>>     >
>>     >   target/sparc/cpu.h         |  4 +++-
>>     >   target/sparc/ldst_helper.c |  9 +++++++--
>>     >   target/sparc/mmu_helper.c  | 12 ++++++++++++
>>     >   3 files changed, 22 insertions(+), 3 deletions(-)
>>     >
>>     > diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
>>     > index 31a16c2af0..1ab420d831 100644
>>     > --- a/target/sparc/cpu.h
>>     > +++ b/target/sparc/cpu.h
>>     > @@ -307,7 +307,9 @@ enum {
>>     >   #define TTE_SET_USED(tte)   ((tte) |=3D TTE_USED_BIT)
>>     >   #define TTE_SET_UNUSED(tte) ((tte) &=3D ~TTE_USED_BIT)
>>     >
>>     > -#define TTE_PGSIZE(tte)     (((tte) >> 61) & 3ULL)
>>     > +#define TTE_PGSIZE_HI_BIT   (1ULL << 48)
>>     > +#define TTE_PGSIZE(tte)     ((((tte) >> 61) & 3ULL) | \
>>     > +                             (((tte) & TTE_PGSIZE_HI_BIT) >> =
46))
>>     >   #define TTE_PGSIZE_UA2005(tte)     ((tte) & 7ULL)
>>     >   #define TTE_PA(tte)         ((tte) & 0x1ffffffe000ULL)
>>     >
>>     > diff --git a/target/sparc/ldst_helper.c =
b/target/sparc/ldst_helper.c
>>     > index 4ec8799d1f..142c1c24de 100644
>>     > --- a/target/sparc/ldst_helper.c
>>     > +++ b/target/sparc/ldst_helper.c
>>     > @@ -186,7 +186,7 @@ static void demap_tlb(SparcTLBEntry *tlb, =
target_ulong
>>    demap_addr,
>>     >                   /* demap page
>>     >                      will remove any entry matching VA */
>>     >                   mask =3D 0xffffffffffffe000ULL;
>>     > -                mask <<=3D 3 * ((tlb[i].tte >> 61) & 3);
>>     > +                mask <<=3D 3 * TTE_PGSIZE(tlb[i].tte);
>>     >
>>     >                   if (!compare_masked(demap_addr, tlb[i].tag, =
mask)) {
>>     >                       continue;
>>     > @@ -217,7 +217,12 @@ static uint64_t =
sun4v_tte_to_sun4u(CPUSPARCState *env,
>>    uint64_t tag,
>>     >           return sun4v_tte;
>>     >       }
>>     >       sun4u_tte =3D TTE_PA(sun4v_tte) | (sun4v_tte & =
TTE_VALID_BIT);
>>     > -    sun4u_tte |=3D (sun4v_tte & 3ULL) << 61; /* TTE_PGSIZE */
>>     > +    {
>>     > +        uint64_t pgsz =3D TTE_PGSIZE_UA2005(sun4v_tte);
>>     > +        sun4u_tte |=3D (pgsz & 3ULL) << 61; /* TTE_PGSIZE bits =
61-62 */
>>     > +        sun4u_tte |=3D (pgsz & 4ULL) ?
>>     > +            TTE_PGSIZE_HI_BIT : 0; /* TTE_PGSIZE bit 48 */
>>     > +    }
>>     >       sun4u_tte |=3D CONVERT_BIT(sun4v_tte, TTE_NFO_BIT_UA2005, =
TTE_NFO_BIT);
>>     >       sun4u_tte |=3D CONVERT_BIT(sun4v_tte, =
TTE_USED_BIT_UA2005, TTE_USED_BIT);
>>     >       sun4u_tte |=3D CONVERT_BIT(sun4v_tte, =
TTE_W_OK_BIT_UA2005, TTE_W_OK_BIT);
>>     > diff --git a/target/sparc/mmu_helper.c =
b/target/sparc/mmu_helper.c
>>     > index 07ba25dfce..8544de097d 100644
>>     > --- a/target/sparc/mmu_helper.c
>>     > +++ b/target/sparc/mmu_helper.c
>>     > @@ -830,6 +830,12 @@ void dump_mmu(CPUSPARCState *env)
>>     >               case 0x3:
>>     >                   mask =3D "  4M";
>>     >                   break;
>>     > +            case 0x4:
>>     > +                mask =3D " 32M";
>>     > +                break;
>>     > +            case 0x5:
>>     > +                mask =3D "256M";
>>     > +                break;
>>     >               }
>>     >               if (TTE_IS_VALID(env->dtlb[i].tte)) {
>>     >                   qemu_printf("[%02u] VA: %" PRIx64 ", PA: =
%llx"
>>     > @@ -869,6 +875,12 @@ void dump_mmu(CPUSPARCState *env)
>>     >               case 0x3:
>>     >                   mask =3D "  4M";
>>     >                   break;
>>     > +            case 0x4:
>>     > +                mask =3D " 32M";
>>     > +                break;
>>     > +            case 0x5:
>>     > +                mask =3D "256M";
>>     > +                break;
>>     >               }
>>     >               if (TTE_IS_VALID(env->itlb[i].tte)) {
>>     >                   qemu_printf("[%02u] VA: %" PRIx64 ", PA: =
%llx"
>>    Hi,
>>    I've run this over a few sun4u test images and it doesn't seem to =
introduce any
>>    regressions. I just need to make sure there is no conflict with =
our AI policy here,
>>    otherwise I'll queue it.
>> I don't think the AI policy might be relevant for such patches. =
Probably any human would have done it precisely the same way. At least =
I'm sure I would.
>=20
> Yes I believe it would be difficult to implement in another way, =
however the AI-user-for tag indicates it contains AI generated code and =
our current policy is not to accept such contributions: =
https://www.qemu.org/docs/master/devel/code-provenance.html#use-of-ai-gene=
rated-content.
>=20
> There is work underway to update the policy to bring it more in line =
with Rust and the kernel, however this won't be completed in time for =
the 11.2 release cycle.
>=20
>=20
> ATB,
>=20
> Mark.
>=20


