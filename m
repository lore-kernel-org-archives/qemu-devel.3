Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB9F606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zo7QEzBu;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hH1RxiV6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdllw-0002Fc-0e; Wed, 16 Dec 2026 04:58:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xdllu-0002Ez-2N
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:58:06 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xdlls-0006Q5-0Z
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:58:05 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8BCk91558757
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 09:58:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=; b=Zo
 7QEzBuFf1TXfsAjR2NF+gsRJj4r4e3lKpq/nRBmonhmtH3t/OIwldTRmsSdHpHtD
 E6a5G3uXqnAAY/QHOusSkLk1gfOdbPYOJnqFGL9d4YMXiXthqEOuoPcgZQLfHaOd
 DTvccDf22vlyZNOuOK4HfVXTpxtz7EYoZSLV2opzA44JmXkeCXh63AUD99XN3Tt0
 joL59ZMDSRLW33yq9zbecU2f4SJxRL23nSgGzaXfQNOSKgrUBdYyWS3AOahWbj3x
 OmZmF8w08VXmeB/bpMr8qGCTzZxkqqh9TVB6Zus8zXqklDwIyCPrkYOGVI11pMNT
 aEjDwgpTRkoJ4fkZfN7Q==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhsqk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 09:58:00 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-680708d94b6so2670530d50.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:58:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415080; cv=none;
 d=google.com; s=arc-20260327;
 b=HRC+1guwDolluk5a7VOlzTswkar6lA0FlwhS21rL5/rPtSR+I2K//9haeA1R93B2+m
 b5iN2Uv+Kj6KpwNbI1QNvQ9uDQg2jrs8zgSWZTT3N16ig81j3ryeRCe+frx5VfOW5sNi
 rmfS0hY0y5Qk5ScjIhI16fKWUzC4qTP8xl0w1b6hF52+M3gmYmz53xOlepX27rUo4gk1
 U1vByzxigXeGI7GsmeQpR9WxyRWzYvObKHWiHCFNAWWC/nQSHQ+FZ8zypnAshRAdMYgM
 QEJ7/NS7NuIUBXqP/5lYEahKgy3Tps9B65z1cj2ld52WDHQbfVUHWdnpxbTzXu9Spiph
 N9Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=;
 fh=gF+1SZUGAKlsWvx+L1o7NF4To4FEQARMgQcqYs8VRJk=;
 b=CUtL5p4W4Ay2uUI9hGr6n4jFDBRG5PI7g23TsVltWuYreNFJXIZfDK1DWj3EfhC7O1
 bPsVrtAD8LrlN0d/A2BghV8PXa2lN12gKKwWcVXjBAOdONiTu/Olwa3+WdxomDyjJkgQ
 Jc6OKNVC/dEVRGYpmGh1hk78GjBSTMzl6xGctao79hnKAemNtTSXLXIkZ71xgJ5FQDzq
 zHxsbGXD0l3rIZk8snuXmrGKGWq7kZClh94HxVkbie6gi3tmyOGKXReig62B/m89oh7J
 5Aqm9AgmjpEZHXfvKIY2xkh+7vOn1kfbRnDYiUwYxtigzIalP1ZI5pfYpmf2TyvOV3Nf
 XERA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797415080; x=1798019880; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=;
 b=hH1RxiV6XZtf7xSubRjWfWiqFISHijUhOeDVn3JDgKqq5GqNnqBMVSYtpO4FCkgfQj
 4+4kvwvR2l3KfVTGEA7Bo6TlA5M8B7c0am2a0qYsf+iumfersvL42bhbbv4fzJ2cP4mZ
 /OxTXYZGMf3pWcXb84/mssew96J+59q0Gw6UeEbvQ9mEDRSsCZQ8lledDYyS3hVUUjwA
 kPaDN6vzzokZJW+PsbI7ldtEookRlmDLQHZJCc65JEi5KEqZ+s5WwfnRbldq2WzSW3va
 mstLuGEH4W5VS0BQfg2E2Je9LyuVHAnLP3uD8LUDPrsJrpBOHaiMQhZzShKOA3usBWUo
 4zNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415080; x=1798019880;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h9cE5XYxoh7sim5eHfT82Q9JnB2mFAIfvGlQOGqGwF4=;
 b=bVT58ExueN7suzmCQUner9FT3QCTBjWWFXCE7qvAKnCjGRbuoWIblR8UxH/kn7i6mH
 QeLSQ9itEyt1XUyaI7lDnHaF/8iNF0zg1kMThiAM19hbPKLh+jeNOcLi3/vQFxtJH259
 ZW9bjpzJPRoztWWomszzvZkUoJFDRnIxp/rtNGF5V4LXLlY6p8QpcU9WigHVCMzr1rIv
 RI6hsLVUF8kyToVNEV0aFJTVsGPF46XcY/wPdjSJAr6mq7tG3SGW/Nhz6Sp655rXkceR
 +mKgFHRpcSyTROSkmHn2qPFYJ68NrOeJy4bpciGD8n772pqWXPIPFBzNEda4VJPDFahV
 MTzQ==
X-Gm-Message-State: AB4q+uFf/pY2Jf1wKFzd12N1sIvSr83MKJqjYoAXgnJ8AUPkIYFubGDl
 8GfykseYhdnKmVL/FGs5ZIRmbMp5gukqF9sjbu2zB+RBJaylPYvei5J7cnwmxiqRfFgmI0beQas
 dvFvBnn57iFG63WksOB2wJpE6/n2cWKVW/gPPWP9EezIoCx9jaaw0bmR/hA0jI0A+FTkJNdF8rj
 XXuLNc5mpwqRlGkS9+QICrVSRy9HQmjsss
X-Gm-Gg: AZFdTZdEARtCa7Ttjtsa2Pi3ozBxrYRMUqpt3sp5d4EyOJA1tIt5V4sToPN9kj9hhZY
 VrNDLM6c/QDHqBI2KoOvdEELWY4sKJzUrzesCyPicAb9umFGfsyBNEh/ARk143m+ioNMzlqObYA
 Sdvzc/lnq5I+V0QoFLOn5cmuOqVwXnP3BAganydtY+GFVprm+EVDBKyjN8L3gTu43GiDrb
X-Received: by 2002:a05:690e:1381:b0:67b:e544:7adf with SMTP id
 956f58d0204a3-680a5ac7582mr545155d50.104.1797415079556; 
 Wed, 16 Dec 2026 01:57:59 -0800 (PST)
X-Received: by 2002:a05:690e:1381:b0:67b:e544:7adf with SMTP id
 956f58d0204a3-680a5ac7582mr545144d50.104.1797415079123; Wed, 16 Dec 2026
 01:57:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <ayF7IsFWYTN160cW@thelio>
In-Reply-To: <ayF7IsFWYTN160cW@thelio>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:47 +0530
X-Gm-Features: Aa3M54q81m5tH9AhWqdHSUnXSuiJ90_ySyARlL26JWt0YAgpq6iYjJI1zzgfkn0
Message-ID: <CAB19ukFtQXv+L=p3Xt8oieRFLLFezr7orJ+e51ydCm87_8M+AQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] RISC-V: ACPI: Add PPTT support
To: Drew Fustini <fustini@kernel.org>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 8vfh5tbwi1qJORZwlPk2c-ce-wILT73N
X-Proofpoint-ORIG-GUID: 8vfh5tbwi1qJORZwlPk2c-ce-wILT73N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX8NKRYQQCoMNy
 jqdzbBKu1QmUK7QaEPMcJR55s1eNbFODkXn2mfxitYGkmK9OwjH0l1n6hm+4enVsi0bFatTdPIN
 SQOGT79eDXsmqnECxeakbNoS1cuL8Xk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX889l72twi1hl
 8fc/g43bwgR7VB1zqYoUd4qfvIGifT0j5BZTWAJ0zRRLq7Wv+kRxWd9LndPR6dpM+Gl4wyq5G6h
 aWOh6TYqLHTcpw0JnsznHP3IXdRzJlXvehFTpo9e9Ah+/rL2MahRWDw4jCEHvxa8gJRGPc+Ncaj
 XC2xDDnDyREjPwgAZVuS9UFf3RZpbFVYWC2gz67h/64zui54PW6iQ1ivWjoY8mtZkLj8F1ofsKi
 7yBTqFRO2P3c7aGyOiP5LD9amfjbocX3n8uvXJbr9GETtBJrTjHjjG3a1JfGgdm5QHOd4SWrYYi
 cGEK5DGEoPfXhtRmaTAfHWxwA2rZsCYBxLFStilc5pF9lOyiDQrUspKhjVp7TbFKpemqBLPVhr0
 tO76VYVFD2qvtMYP9yTSD0XUQTmQOVbEL0IGy28TCR8y6qrfWMkNyt91i3Eos/3IYpeqyDwuxx1
 qSluM7rf0HbxLWKso6g==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2260a8 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=mDV3o1hIAAAA:8 a=69wJf7TsAAAA:8 a=VwQbUJbxAAAA:8
 a=mybl56d2XRPmCinhTUYA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunil.laxminarasimha@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: sunilvl@oss.qualcomm.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:08=E2=80=AFPM Drew Fustini <fustini@kernel.org> =
wrote:
>
> On Thu, Dec 03, 2026 at 11:03:51PM +0530, Sunil V L wrote:
> > Hi all,
> >
> > This series adds ACPI Processor Properties Topology Table (PPTT) suppor=
t
> > to the RISC-V virt machine. PPTT allows the guest to discover the
> > processor and cache topology exposed by the machine, which can help wit=
h
> > scheduling and cache-management decisions.
> >
> > RISC-V does not provide an architectural mechanism to discover cache
> > topology through CPU registers. Therefore, the cache information needs
> > to be provided by the CPU model or platform.
> >
> > Following review feedback, the default cache definitions are moved into
> > the CPU model rather than being hardcoded in the virt machine. This
> > allows the virt machine to use the cache information provided by the
> > selected CPU model and enables vendor-specific CPU models to define
> > their own cache configurations in the future.
> >
> > The series also updates the bios-tables-test data for PPTT.
> >
> > This work builds on the earlier discussion and implementation:
> > https://lists.gnu.org/archive/html/qemu-riscv/2024-01/msg00928.html
> >
> > I have retained Sia Jee Heng's contribution and included his
> > Signed-off-by tag in the relevant patch.
> >
> > Changes since v2:
> >       1) Added cache descriptor fields to the RISC-V CPU definition.
> >       2) Removed hardcoding of cache values for generic cpu.
> >       3) Updated the virt machine to get the cache details from the CPU=
 model.
> >       4) Added documentation patch for virt machine as per Alistair's f=
eedback.
> >       5) Updated RB tags.
>
> Thanks for sending v3.
>
> I tried v3 on riscv-to-apply.next and I don't see any caches in the PPTT
> with rv64 or max because neither sets cache_desc. My RQSC series needs
> the caches to be in the PPTT.
>
> Is the plan for a vendor cpu to add them in a follow-up?
>
Hi Drew,

Yes, I have removed the hardcoded cache values based on Alistair's
feedback. As a result, the PPTT generated for a generic RISC-V CPU
will not contain cache information.

For testing, you will need to make changes similar to those in this
QEMU patch (https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg010=
99.html).

A vendor-specific CPU with actual cache information should define its
cache details in the CPU definition structure.

Thanks,
Sunil

