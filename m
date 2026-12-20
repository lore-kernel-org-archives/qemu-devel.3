Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722E1606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Q2/zm1VP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf836-0000fz-6p; Sat, 19 Dec 2026 22:57:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xf830-0000fg-Mw
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:57:23 -0500
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xf82w-00019V-OV
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:57:22 -0500
DKIM2-Signature: i=1; m=1; t=1797739034; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:jDytIsbD2Tzfbnz6tP0yVkm4//rf
 O8b4m4mESPPXfxbXT71CVDDf6nQpfL1DoHUHm8UzwyToJphHOgmqK0mmb40NmiOFdtecVb5H47+
 2VR/C9xWtTDl2nSJFeQp/QHU7oVC30LvuwRQHvD/Wpoc6ocxItkRdwJv68DrDClDiC3xKYpeUKC
 8S0Voylk1tPOvY2uKVc3M1nDVJ7H2yKoiKOk8K8GayYkQq1N2JuM3WaHbNr4uPah1FDU8xuoad2
 dHH3DkU4FWfgzLStrXb2lGUrrAg6o4daq/KaedOfgytSx0XxYSIOz9SUVkciK04CxNBGttWcdcp
 xh7kWZ9hXSMdIw==;
Message-Instance: m=1; h=sha256: kIHYosVj+C5epkV4IOVg5FbY3yDnJEtulDvjdKQ7xH0=:
 IhNNU+tPL/ZVDARn6CHIyAESAzFIE6wfQ6Dr2CyJobA=, sha512:
 hNoyG9cYuQS4hKhKpJJ3sOi+PgXcssnhmD8OAdvyi1UrSTsZVlqONwuZIg8GgHMcD4CCPMUBzxx5tcwZp433uQ==:
 XbVbAv/SvqQd+rd2MseIeVSfNk/HmjJySQv3Dr9ReAVwXT6OnmGXbjN+aqpcgTdCCICtHanSSoA4HYEbAx7bqg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797739033; x=1798343833; i=deller@gmx.de;
 bh=IhNNU+tPL/ZVDARn6CHIyAESAzFIE6wfQ6Dr2CyJobA=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Q2/zm1VPmfpPM3zFhioDZEfuwgwSnSP2sncmRxGTZhkaTCcYCn5VpeSIepSou2Sj
 czEL7fWRP/7s1diqopmnKl8Jb+QFz3vase0Dzs+75byY1rQcHbEy50fcdpdwnjLjr
 tb4izdj/BjfzoQENmkZcYTh3I1pkhmibN9pCtRAecx1m4dorSnKvPNovoy7S+Z/Q6
 EHUha4Hf05JdrhfhdQHm3wjeYiJ8xE//ivZOQw6lm308JIL+d1JuuLz00tPuigsWw
 MP38rSqu4J+FREfziDNCKestpUuxHEV5jO+yCgT38Brgy8nw61AFWtkIDKqkzeFNh
 TPMbvdhk4ZzhLHXRvA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N3bX1-1yMP6p3us7-00s7Tp; Sun, 20
 Dec 2026 04:57:13 +0100
Message-ID: <eabf5c3c-f412-4594-9cdf-d9a8c5f011b4@gmx.de>
Date: Sun, 20 Dec 2026 04:57:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 05/19] linux-user: add QEMU_MMAP_TOP for a kernel-like
 top-down layout
To: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Matt Turner <mattst88@gmail.com>
References: <20261218224833.3097-1-deller@kernel.org>
 <20261218224833.3097-6-deller@kernel.org>
 <af651a91-8a89-4fb4-a20a-b5129ea3bc58@linaro.org>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <af651a91-8a89-4fb4-a20a-b5129ea3bc58@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:43yvdkB8xfM3G2sR2TbWg8Wa9b89OJmO2WCD3EjMjlhsEdOpFYd
 udcO59SHIDGe6bF/5A1X0ZgMM0OOxHA8otEKKjz2co1iyeasWjE3oJZHDjNZ14TPQMnDV2J
 itcl1tIJfeNQAbnf/LkmpasTaprPOgBm0a9Th9/5lefRwujeGi59BvOSNOluOeIKfMMRzcV
 N0cb3tTJFl0y1wHtUG56A==
UI-OutboundReport: notjunk:1;M01:P0:zxqJ8Dkv/PQ=;2Wkqo6BCernE+tA58T5QoRoA9d3
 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
 bEg=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 03:23, Richard Henderson wrote:
> On 12/19/26 09:48, Helge Deller wrote:
>> --- a/docs/user/main.rst
>> +++ b/docs/user/main.rst
>> @@ -101,6 +101,17 @@ Command line options
>> =C2=A0=C2=A0=C2=A0=C2=A0 bytes). \"G\", \"M\", and \"k\" suffixes may b=
e used when specifying
>> =C2=A0=C2=A0=C2=A0=C2=A0 the size.
>> +``-mmap-top address``
>> +=C2=A0=C2=A0 Allocate an mmap without an address hint at the highest f=
ree range
>> +=C2=A0=C2=A0 below the address, as Linux does, and map a stack that gr=
ows up (on
>> +=C2=A0=C2=A0 hppa) at the address. The address must lie in the reserve=
d guest
>> +=C2=A0=C2=A0 address space (``-R``), which is reserved by default for =
32-bit
>> +=C2=A0=C2=A0 guests on 64-bit hosts. To reproduce an hppa process's la=
yout under
>> +=C2=A0=C2=A0 ``setarch -R``, use 0xfff00000 less the hard stack limit,=
 or less 100
>> +=C2=A0=C2=A0 MiB if that limit is unlimited: 0xf9b00000. With a finite=
 limit, also
>> +=C2=A0=C2=A0 pass ``-s`` no larger than 0xfff00000 less the address, b=
ecause QEMU
>> +=C2=A0=C2=A0 maps the whole stack up front.
>=20
> I objected to this on list.

Oh... sorry! I didn't interpreted your answer as objection. My fault!

> Please don't merge it now.
Sure. I send a new pull request, without this patch.

Thanks!
Helge

