Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C505606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1fvGix+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjbF-0003CW-NS; Wed, 16 Dec 2026 02:38:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aivars.kalvans@gmail.com>)
 id 1xdjbE-0003CM-1R
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 02:38:56 -0500
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aivars.kalvans@gmail.com>)
 id 1xdjbB-00063B-Os
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 02:38:55 -0500
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-3afe9073bc3so14001171fa.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 23:38:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406731; cv=none;
 d=google.com; s=arc-20260327;
 b=ZcEr7gJHlHRJmQ2RapkcnkzPhl2ZemSrjhur6lKLBsJ47Me/Ujl0vgMMtRm3eNxVyM
 PqYMeNKVBnIlVrLu8ShyqgYHu2w0ZmhHnU1D/Iwc2W8rGM6wP/GOEewr/SG7yKn5CsQU
 XGhnAYnZyetMXGflf0hnd/i143Sdh8NWBQo9POSHfLzMjFRKW+mia0y2ELcm+PuhuATR
 TVEu7EnN63x6rc7gYZZVeZVgbwf6xp1qrARhmSrezoarWAOC1+Qh2EOlqWHFw139CoS8
 BYtidm2bckZ73hgO2RqthAhioRQ3B5B3VPebBRpM8FJ4XDSDxcCko/Mrsj/5nDIwKzgv
 Z4hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=OaBy9E57FTRu3x3DbfMhjQnvGxI1hQHPRRbeW2bnn6k=;
 fh=PnYt+qEB9tAfMKoqBm2xjKOFpYyFFGPudh5cVIoieJM=;
 b=bJTzv0KesHK6jibk6qnF4KxVYVvVAyZ8HP36mR8tsV0+eFTPd5JLlI28V2BwlkWG1q
 WCdIbDWyWFUefo7zHXDeJ8sTShSJ0OkaTCpIEAA8oV/EP4a2kKT6c9kvftMKR1ZKCU80
 cvap/s1YXwpjzRGtTxIr2EEyK7nSU5qBKW9+gjqFESk4ZLtui84XW3HeUtyqhs/EsWIi
 vio3U8RGHmkC33Y2FEhuoOp2wyUi7HNrjZC7h+KAOZwAruGRZZEjy0Hute4neKfpx3L5
 6+Pgru6S9v3D84mDtC+wV2h+U+KVJxWO0KM72hD0nFOq67tj3w6g2o43GwjxGx3bG9cC
 TjIg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797406731; x=1798011531; darn=nongnu.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OaBy9E57FTRu3x3DbfMhjQnvGxI1hQHPRRbeW2bnn6k=;
 b=A1fvGix+x8zTRDeemgWcxpihfNCSY76uqGfotAp2bYFaAvTBRcRyMOm3v8B6oMF2R9
 qtUIniqcpptQQ43DQYzHjURnAXndv1K8WrIc5uisDqXG3hMUGT7sqOa6zxKaVepT66Pl
 LVGql+pLL4PoX/A2S3Ok1XHIx6Ia1JgH6Md+db3OSbWmWyIIX7+RRIK4Sp6EAwAuns1Q
 VEbzljo5oUi4+bXnLMyKupkhUh//xJILOjRGd2uVuAWdyju6XCq9KH327krvrcnDYQk1
 cB0Ypqk/zQbfALBxeuen9sYVqemDo83xtqq7Dx2mSCnS5CsVy71cg6C8dX1PTVWyvwEj
 2PPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797406731; x=1798011531;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OaBy9E57FTRu3x3DbfMhjQnvGxI1hQHPRRbeW2bnn6k=;
 b=N4b2JD7Lcp4ZBhxiTr+WsZ6lRqs2ZwiJ6gjclsqiJ2VB7qhj9YDrBEkh1ZcbyY76Qj
 pz2O13H5hTn7okXr6FTQg0h1ZC4XH8AEFcb63HJ7DGJWZZv3JRdmon7iKm0dk2Wcok7c
 F40CLEOO4MSG/sFIV01b4SU1QZkOggUFpByMrIWIecdsVbHeKMqtnOUN+xROZe+eHSQh
 PYAsitf+JjUkseG6fa0XdPwU71cbKxsruyfz12jwW5HAJjLTLyRDzEvovQKD8LSuhaGu
 0D8X0IA+cVPHy0IepVecDugXNmXq0ZSDWRmiPp/ldxYhhbymdXiVw5y0y3/TD+4342CQ
 h2Ew==
X-Gm-Message-State: AB4q+uGClnrMxR6NR1GGAN5G5W/AebyXuJ+PQvC/3ayQcQDCOvqHdDzS
 V+d6URuZB5zcLApHc+njmAOIZDmdHcpBJ5vbGEFq6RCkGIt4YwnnjfauXEVoWdj4j6CYidLh0lm
 cV7V/4lbFu6WYdYarJib9xTFUf8fW77YR/X7v
X-Gm-Gg: AZFdTZfx9TaXfEjQi9Seqwn63xyO5j0Uhos6ELWfADQzqpjimTRoRoKQFgBNGoEhyOx
 2VZ/AtwkuuHmsDY1EhMC3uKBK5rVdo7ENy+Tk0FRH1ZvnZBsDAXnec3QUVClp2ikhI/BelhVjz3
 nlGf5/79R8lQVV/im/4j4s2dcv6l66eidxS6wpl2Cxarq2b+P4wCv/c2pRcnDCCas3PlQcvI7F7
 dQNbO1SX78NhX/L5KdJX+Ustfjj0bbJgdQyQ973Pxc5TqdfnrAoyHdJzhpNPu1fMgw0BlsY3A/4
 u1mUxqOiJOoGOLDkGYdW8twLxAlSR47cmONna3TeJPeNMY2iB3fI9QN/nhfGh2qvx/qRwuUSkgM
 TyYlzb+3PMhV/KjHUElNnSZEGbjUBTN+hTWLyJqjW8oNeQVbsC+LAyU1AbJqEBP9NEq9c9wNUhH
 NGBv7CSJoOj7T74KWEQZzFxvRqXIW745rAc42elny9a46QtneB
X-Received: by 2002:a2e:bcc3:0:b0:3aa:e460:a1e with SMTP id
 38308e7fff4ca-3ba07cd2c0cmr3397181fa.8.1797406730768; Tue, 15 Dec 2026
 23:38:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "aivars.kalvans@gmail.com" <aivars.kalvans@gmail.com>
Date: Wed, 16 Dec 2026 09:38:39 +0200
X-Gm-Features: Aa3M54oI2ck6265DsC-T-Yx8Fax0kNwb1GR9oXgKbb72aT_8rrtR9lfKce-WqPM
Message-ID: <CAC2VC9j_V3OVKfWdqom6uX+mquBrk4o6frbhro=15s7-xLazHg@mail.gmail.com>
Subject: Working Solaris 10 on SPARC64 sun4u
To: qemu-devel@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000b458420662bb5d5f"
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=aivars.kalvans@gmail.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_KAM_HTML_FONT_INVALID=0.01 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b458420662bb5d5f
Content-Type: text/plain; charset="UTF-8"

Hi!

I got Solaris10/sparc64 on qemu working for my build farm:

# uname -a
SunOS solaris10 5.10 Generic_147147-26 sun4u sparc sun4u
# psrinfo -p
4
# psrinfo -v
Status of virtual processor 0 as of: 12/16/2026 07:26:58
  on-line since 12/16/2026 07:23:04.
  The sparcv9 processor operates at 100 MHz,
        and has a sparcv9 floating point processor.
Status of virtual processor 1 as of: 12/16/2026 07:26:58
  on-line since 12/16/2026 07:23:05.
  The sparcv9 processor operates at 100 MHz,
        and has a sparcv9 floating point processor.
Status of virtual processor 2 as of: 12/16/2026 07:26:58
  on-line since 12/16/2026 07:23:05.
  The sparcv9 processor operates at 100 MHz,
        and has a sparcv9 floating point processor.
Status of virtual processor 3 as of: 12/16/2026 07:26:58
  on-line since 12/16/2026 07:23:05.
  The sparcv9 processor operates at 100 MHz,
        and has a sparcv9 floating point processor.
# svcs -x
# mpstat 1 3
CPU minf mjf xcal  intr ithr  csw icsw migr smtx  srw syscl  usr sys  wt idl
  0   44   1  319   419  221  112    4   15    9    0   225    6  10   0  85
  1   46   2   43   129  101  123    4   18   12    0   294    8   3   0  89
  2   51   3   35   126  101  166    4   20   13    0   399    8   4   0  87
  3   53   3   41   154  101  139    4   17   11    0   307    8   4   0  88
CPU minf mjf xcal  intr ithr  csw icsw migr smtx  srw syscl  usr sys  wt idl
  0    4   0  327   412  207  125   65    0    0    0     3   94   6   0   0
  1   14   0    1   116  103    4   10    0    0    0   209   93   7   0   0
  2    3   0    0   109  101    0    7    0    0    0   313   96   4   0   0
  3    1   0    3   116  103    6   10    0    0    0    57   99   1   0   0
CPU minf mjf xcal  intr ithr  csw icsw migr smtx  srw syscl  usr sys  wt idl
  0    3   0  318   407  206  119   62    0    0    0     4   92   8   0   0
  1    1   3   25   111  101   10    9    0    0    0   346   95   5   0   0
  2    5   0    0   108  100    0    7    0    0    0   211   95   5   0   0
  3    3   0    3   115  102    6   10    0    0    0    16  100   0   0   0
#

Interactive serial console input on sun4u works, verified using standard
Solaris 10 DVD installer (-vga none -display none -serial stdio)
SMP works with up to 4vCPUs. Working through gcc7.5 compilation with -j4
right now.

I did that with the help of agents, cleaned up some slop, expect there to
be some more. If you want to try it out now, you need these changes:
https://github.com/aivarsk/qemu/pull/1/changes
https://github.com/aivarsk/openbios/pull/1/changes
And the install DVD from
https://www.oracle.com/solaris/solaris10/downloads/solaris10-get-jsp-downloads.html

I will clean up (as much as I can), submit SMP RFC and patches upstream but
most likely after the holidays. If anyone wants to pick it up, I don't
mind. My primary goal was to compile and verify some C++17 on
Solaris10/Sparc64, will work on that for a while.

-- 
Aivars

--000000000000b458420662bb5d5f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>Hi!</div><div><br></div><div>I got S=
olaris10/sparc64 on qemu working for my build farm:</div><div><br></div><di=
v><span style=3D"background-color:transparent"># uname -a</span></div>SunOS=
 solaris10 5.10 Generic_147147-26 sun4u sparc sun4u<br># psrinfo -p<br>4<br=
># psrinfo -v<br>Status of virtual processor 0 as of: 12/16/2026 07:26:58<b=
r>=C2=A0 on-line since 12/16/2026 07:23:04.<br>=C2=A0 The sparcv9 processor=
 operates at 100 MHz,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 and has a sparcv9 floa=
ting point processor.<br>Status of virtual processor 1 as of: 12/16/2026 07=
:26:58<br>=C2=A0 on-line since 12/16/2026 07:23:05.<br>=C2=A0 The sparcv9 p=
rocessor operates at 100 MHz,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 and has a spar=
cv9 floating point processor.<br>Status of virtual processor 2 as of: 12/16=
/2026 07:26:58<br>=C2=A0 on-line since 12/16/2026 07:23:05.<br>=C2=A0 The s=
parcv9 processor operates at 100 MHz,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 and ha=
s a sparcv9 floating point processor.<br>Status of virtual processor 3 as o=
f: 12/16/2026 07:26:58<br>=C2=A0 on-line since 12/16/2026 07:23:05.<br>=C2=
=A0 The sparcv9 processor operates at 100 MHz,<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 and has a sparcv9 floating point processor.<br># svcs -x<br># mpstat 1 =
3<br>CPU minf mjf xcal =C2=A0intr ithr =C2=A0csw icsw migr smtx =C2=A0srw s=
yscl =C2=A0usr sys =C2=A0wt idl<br>=C2=A0 0 =C2=A0 44 =C2=A0 1 =C2=A0319 =
=C2=A0 419 =C2=A0221 =C2=A0112 =C2=A0 =C2=A04 =C2=A0 15 =C2=A0 =C2=A09 =C2=
=A0 =C2=A00 =C2=A0 225 =C2=A0 =C2=A06 =C2=A010 =C2=A0 0 =C2=A085<br>=C2=A0 =
1 =C2=A0 46 =C2=A0 2 =C2=A0 43 =C2=A0 129 =C2=A0101 =C2=A0123 =C2=A0 =C2=A0=
4 =C2=A0 18 =C2=A0 12 =C2=A0 =C2=A00 =C2=A0 294 =C2=A0 =C2=A08 =C2=A0 3 =C2=
=A0 0 =C2=A089<br>=C2=A0 2 =C2=A0 51 =C2=A0 3 =C2=A0 35 =C2=A0 126 =C2=A010=
1 =C2=A0166 =C2=A0 =C2=A04 =C2=A0 20 =C2=A0 13 =C2=A0 =C2=A00 =C2=A0 399 =
=C2=A0 =C2=A08 =C2=A0 4 =C2=A0 0 =C2=A087<br>=C2=A0 3 =C2=A0 53 =C2=A0 3 =
=C2=A0 41 =C2=A0 154 =C2=A0101 =C2=A0139 =C2=A0 =C2=A04 =C2=A0 17 =C2=A0 11=
 =C2=A0 =C2=A00 =C2=A0 307 =C2=A0 =C2=A08 =C2=A0 4 =C2=A0 0 =C2=A088<br>CPU=
 minf mjf xcal =C2=A0intr ithr =C2=A0csw icsw migr smtx =C2=A0srw syscl =C2=
=A0usr sys =C2=A0wt idl<br>=C2=A0 0 =C2=A0 =C2=A04 =C2=A0 0 =C2=A0327 =C2=
=A0 412 =C2=A0207 =C2=A0125 =C2=A0 65 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =
=C2=A00 =C2=A0 =C2=A0 3 =C2=A0 94 =C2=A0 6 =C2=A0 0 =C2=A0 0<br>=C2=A0 1 =
=C2=A0 14 =C2=A0 0 =C2=A0 =C2=A01 =C2=A0 116 =C2=A0103 =C2=A0 =C2=A04 =C2=
=A0 10 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 209 =C2=A0 93 =
=C2=A0 7 =C2=A0 0 =C2=A0 0<br>=C2=A0 2 =C2=A0 =C2=A03 =C2=A0 0 =C2=A0 =C2=
=A00 =C2=A0 109 =C2=A0101 =C2=A0 =C2=A00 =C2=A0 =C2=A07 =C2=A0 =C2=A00 =C2=
=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 313 =C2=A0 96 =C2=A0 4 =C2=A0 0 =C2=A0 0<=
br>=C2=A0 3 =C2=A0 =C2=A01 =C2=A0 0 =C2=A0 =C2=A03 =C2=A0 116 =C2=A0103 =C2=
=A0 =C2=A06 =C2=A0 10 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =
=C2=A057 =C2=A0 99 =C2=A0 1 =C2=A0 0 =C2=A0 0<br>CPU minf mjf xcal =C2=A0in=
tr ithr =C2=A0csw icsw migr smtx =C2=A0srw syscl =C2=A0usr sys =C2=A0wt idl=
<br>=C2=A0 0 =C2=A0 =C2=A03 =C2=A0 0 =C2=A0318 =C2=A0 407 =C2=A0206 =C2=A01=
19 =C2=A0 62 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A0 4 =
=C2=A0 92 =C2=A0 8 =C2=A0 0 =C2=A0 0<br>=C2=A0 1 =C2=A0 =C2=A01 =C2=A0 3 =
=C2=A0 25 =C2=A0 111 =C2=A0101 =C2=A0 10 =C2=A0 =C2=A09 =C2=A0 =C2=A00 =C2=
=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 346 =C2=A0 95 =C2=A0 5 =C2=A0 0 =C2=A0 0<=
br>=C2=A0 2 =C2=A0 =C2=A05 =C2=A0 0 =C2=A0 =C2=A00 =C2=A0 108 =C2=A0100 =C2=
=A0 =C2=A00 =C2=A0 =C2=A07 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=
=A0 211 =C2=A0 95 =C2=A0 5 =C2=A0 0 =C2=A0 0<br>=C2=A0 3 =C2=A0 =C2=A03 =C2=
=A0 0 =C2=A0 =C2=A03 =C2=A0 115 =C2=A0102 =C2=A0 =C2=A06 =C2=A0 10 =C2=A0 =
=C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A00 =C2=A0 =C2=A016 =C2=A0100 =C2=A0 0 =
=C2=A0 0 =C2=A0 0<br>#<div><br></div><div>Interactive serial console input =
on sun4u works, verified using standard Solaris 10 DVD installer (-vga none=
 -display none -serial stdio)</div><div>SMP works with up to 4vCPUs. Workin=
g through=C2=A0gcc7.5 compilation with -j4 right now.</div><div><br></div><=
div>I did that with the help of agents, cleaned up some slop, expect there =
to be some more. If you want to try it out now, you need these changes:</di=
v><div><span style=3D"background-color:transparent"><a href=3D"https://gith=
ub.com/aivarsk/qemu/pull/1/changes" target=3D"_blank">https://github.com/ai=
varsk/qemu/pull/1/changes</a></span></div><div><a href=3D"https://github.co=
m/aivarsk/openbios/pull/1/changes" target=3D"_blank">https://github.com/aiv=
arsk/openbios/pull/1/changes</a></div><div><span style=3D"background-color:=
transparent">And the install DVD from</span></div><div><a href=3D"https://w=
ww.oracle.com/solaris/solaris10/downloads/solaris10-get-jsp-downloads.html"=
 target=3D"_blank">https://www.oracle.com/solaris/solaris10/downloads/solar=
is10-get-jsp-downloads.html</a></div><div><br></div><div>I will clean up (a=
s much as I can), submit SMP RFC and patches upstream but most likely after=
 the=C2=A0holidays. If anyone wants to pick it up, I don&#39;t mind. My pri=
mary goal was to compile and verify some C++17 on Solaris10/Sparc64, will w=
ork on that for a while.</div><div><br></div><span class=3D"gmail_signature=
_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature" data-smar=
tmail=3D"gmail_signature">Aivars<br></div></div>
</div>

--000000000000b458420662bb5d5f--

