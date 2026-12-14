Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91559606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FjmasKzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbBJaaGJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4ZQ-0002gE-MC; Mon, 14 Dec 2026 06:50:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4ZE-0002ZS-R7
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:50:09 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4ZB-00008t-Nv
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:50:08 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHolc634221
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TEHeUbwZ5Ok19K7dNZsfHoDOzylEwQ3lxcqDw1/si0U=; b=FjmasKzZzpvLFFSv
 FrQp7WqsLU49CJ5nVqB7IW1gRXO0k2IsOYcOdp23SDTlJgfiaRs5imcKs2Fn/MJo
 4nI1Q1c/g4WFzxoOf3UqXrOMnjeT+4tevqtCsIWtKA/h/3+iPprFnawNNwAZ9WDn
 3D9HvCFHlKh9oOaoMyYSFh8A/gzFxUb6iVKm/8PRrE7r/AlkS9Mk0XJaB4ZIOrbb
 un+tVCvmWnXtfQrpXWUrZz4Z5UoJpobi8kJRIYoR0fo0bMTqsF5cgk3AQbjdNftk
 8ITLxrjciIx6iMfiqg7PW9mBM3M3VK38Ei30pzaZ6bMkJcgZPYmEWnHhXCsj1eIj
 R/wJ7A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj1g9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:50:01 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923b3f67766so38197396d6.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797249001; x=1797853801; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TEHeUbwZ5Ok19K7dNZsfHoDOzylEwQ3lxcqDw1/si0U=;
 b=HbBJaaGJwLMQaDIw9dv9+UHzivP7qo4WJ+YsQo4taAOX9/kEn/UvKrcdi1EZET44tS
 mgAP4xraaPNIQPSOw7BDTxY26rtVfAi0LiGMVr9ST5RJdWYD0I4qyZt++VHYtowy0sMk
 WLrMqw3bU02rfatuS/Gbn/JdEZYO5BUoKp1tO+G5fZQ1Ieoyf1CG8D6e8dI7BcITIV0r
 l2Ix6LAw8XTp1av9HZMzsIJ8Q5BnMHy3VLhz8streNa2X81rkVpXJa1YTgumIPHhYEOg
 Cx1dwW5JfBMcZW/ZQt2aHU3LrBX84ZhDV6Jk87WJhRIGQ8isf1jlPv8lG7STExkU5W8D
 FyIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249001; x=1797853801;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TEHeUbwZ5Ok19K7dNZsfHoDOzylEwQ3lxcqDw1/si0U=;
 b=QuGDBOoT/bKflSIhvNI/thxey3gXiW6X3VqNS+miOHDaXQc8KhLJjZo7GFVI7JfqTA
 VfyNZEXagJS1dcIpIhF9dM31OygciARiMKP1ORP7BhaSyrZGX9kOLzztXbhAd6CsESnB
 KZLnb+ISJYLPj2Cc2TrIzFAy/vT8zV1TzheVQqz9x5LjDvAdZDJZ/ovJC6XJhhKlRBYy
 Zq4STmzRkJkXn9W95XYxwqXQMNhBb9wiM6INRZIZEplUQFMgmr39FMsBfWWcvmrtZGnA
 iGZG9dhK1LzzfAwutrhVGGx4YiH6lKSxnUnEGtDZsOSVZcAACXljV4LbEFuhVLxeqYdl
 WlAQ==
X-Gm-Message-State: APuU4Z8+e0wIMANAnSnkBGse+3NANOmLIuoOmy0uXXgfwCugY17TWSWI
 tW/USwyEMEdo6gj+3I6sTnKDvUKng9JTssio216tYU/gEraQmmiyo3+53EWWE5Lwd0fYySNuOEw
 MZxGIyhmxoIWDsZ8FRlsvxuaZ27X9kX9lQkQWdKGu4QcYhTlQ6X9J7o52iw==
X-Gm-Gg: AZFdTZfaqWEvExufVYo1Bv972iT2HigvlMShcuJcjVzYUygO0STp5bmyxcw+ENLl0MP
 dOkkxaN9UJhpuqYkEcYjU7VK6hsdlRg0OLDJW5hfvyXbg18b8zSy7KnssPlsuaz2XMnFJ2c3wuy
 EnIMXsOFxdvjHQK0bvw/8VLo3ETgnb2l5xf1JAFmqH6M8wUPRKR3Iedk51s8AhbntDmnQEsEmiw
 BO0v/Ha7B0bn7opCwvGfQw46951Ti++cYapBG3P54eFYg54R6lo0o36bd5hGTthHiPaqaOdmC59
 UMAx6MPC3D70fC44xXq4QCL8mKIz8128ciSeHqrHCdDIK0xgstpd+fTEtR5WFnnqg4XwG74pzyy
 dvBwX0iBvmL1EWAsJ+dTeW+gS79gqSFhKS6E86fOc8frMKdJkbILSW3YoqdWx96ME2BNCGRvYu5
 rTQTFMRQushbJMs0ugJw==
X-Received: by 2002:ac8:6681:0:b0:55e:ac37:bf7b with SMTP id
 d75a77b69052e-55eac37bfebmr76247091cf.20.1797249000652; 
 Mon, 14 Dec 2026 03:50:00 -0800 (PST)
X-Received: by 2002:ac8:6681:0:b0:55e:ac37:bf7b with SMTP id
 d75a77b69052e-55eac37bfebmr76246731cf.20.1797249000008; 
 Mon, 14 Dec 2026 03:50:00 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd858058cesm42777475e9.12.2026.12.14.03.49.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:49:59 -0800 (PST)
Message-ID: <b6764327-84f1-45a6-8830-945ad6ef8b28@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:49:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-stable@nongnu.org
References: <20261214110519.52206-1-philmd@oss.qualcomm.com>
 <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX1h3QT+srRe2q
 rwMoXhnnwxUgLEo7Ortbg+hXJpydFifk0y3cP5djZvvy54d/K9J+9Yky4bn01pm9MGjAOraAAFj
 uLWLAEDGMXfCax1LbQHAkObZaPJlkaU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX4Fcu0yj1uj+f
 FW0TiaJFKzHuKhgLEgMBcJmes5YzHEL5j8zzpjoikXnTF6GWmb2KeEho285RtH+Ui5u53ehgmEr
 /f7XqhaiioNjVE5+wAK2uxsx88EIB7tVHqYu2rpdtajKoN1nW3FhClrOiyPTRMRNjya2XrZ8GJ1
 sNT0Gn/PDEElX0dyagyhyjEp3mOI0FTrVS0/Byz8LCrcgqj8pnvrw6jN28kXCEhm6BZcbiC1qCd
 kbEktaQncQ2bCySWWMsINveElh2uNN66E4VOe3DYtv6XjFnP//K+ixVGzY4/9bTLfnlSX4lUE0n
 CqNjRXu67758NNb+V7E/z8/4l/ChR6IqUq2vz/kXwu2+YmdR7JPbbpplgxKa792cxIGea/yFYpJ
 sbb+Dqkl+FFOSRdZ39ePpD8jz2jubmCwPK4ScOf6uRE7d+GVxi35yxnESwOFtMtvtD+ySHky/8W
 Se2p0Wr1PkuYoyQmz8w==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fd7e9 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=MKhgcBlZTTFcWGJeoIIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: jzXQcckZujHWzNpDzqCcjfzF85mlSfD0
X-Proofpoint-GUID: jzXQcckZujHWzNpDzqCcjfzF85mlSfD0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/26 12:08, Peter Maydell wrote:
> On Mon, 14 Dec 2026 at 11:06, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> The AGP and internal host bridges pass their pci_mmio and pci_io
>> regions to pci_register_root_bus() without initialising them, so
>> mapping anything on either bus (PCI bridge, device BAR) crashes.
>> Initialise them as the main host does.
>>
>>    $ qemu-system-ppc -M mac99 \
>>      -nodefaults -display none -S -monitor none \
>>      -device pci-bridge,chassis_nr=1,bus=pci.1
>>    Segmentation fault: 11
> 
> Does this mean PCI has been completely broken on this machine type
> for years, or do simple uses of PCI devices work by luck?

Board devices and -devices work when using the main bus (no 'bus='),
the problem is when specifying AGP or internal bus, IIUC it has always
be broken (since v3.0.0).

Reading further, my patch only prevents the SEGV but the devices remain
unusable as the CPU can not reach the BARs.

Also:
Fixes: e226efbb2624 ("uninorth: move PCI IO (ISA) memory region into the 
uninorth device")

