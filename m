Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFA9606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INhUC5vv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5i1nzYq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbgwK-0001Ig-GU; Thu, 10 Dec 2026 11:24:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbgwI-0001De-9O
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:24:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbgwG-00068G-0S
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:24:13 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BADKCSU099152
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8ajEk4CNaUWfRyFCEp0pYk7NfmXeGZKuOsLshtQXmow=; b=INhUC5vvsAwNyKPf
 rnDs+mgCMl8ntXshklVWIGMTLHvY5/SxmneUY4PRtfNyIFNH5h5zzNmMR4oYAQdj
 RzRiNbbtxF1bSgPYnqyeq1bCR7cbq6AtL3kCdOfBW4zE82YpSEGB+hiHQQz0j0oY
 Z2DMCSO5rGuUozzG4IhZ+GSq6xkk5Z/wdIbPLGYVd8J6Yhutm0f3/N7lw4E0NK1g
 u6dABXEj6/oPvRtQrcz81Fy5kLce+J2LCkmnsj1rjIJsns8plmMVJH1tP6DBQd10
 Zp4VR7yR3qmt499Oq21dinMek6hH3KsCzPZcVv1WsBc3Ata268upe6xLsffSHl4u
 05nZFQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngj9bp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:24:09 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386c3309469so3759621eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796919849; x=1797524649; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8ajEk4CNaUWfRyFCEp0pYk7NfmXeGZKuOsLshtQXmow=;
 b=Z5i1nzYq1nAjSGHLiPOfG+ylype51eKfw7UT+TGGof4iGfYnzlvEQPD507DW8CS/Ta
 tAIfJBLcCRurvIoJuwwWbPhzf9+3IHDhoKZbjRLu1I1KQtsq6O44rO3hQr3cmKcK6x5x
 LlzfFA0GjBpZEclEvrL+4jHjx2eEsy9sg3771yBRsEGZHe4yQaQfVGDbprm+3WofWb/3
 ABfAj2AI5USu4IeVStQXZV4zlp8ytr7y3n5ZLfVGH+EFN5RxbcC/UMQwjD0iKOTKiXC2
 7H/ktuY45oOyKHxnvE56cH1Y2x4a/x60Cbn3fAFrLs9ON9eyEUp+3RFwOvuXlIvnW197
 yYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919849; x=1797524649;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8ajEk4CNaUWfRyFCEp0pYk7NfmXeGZKuOsLshtQXmow=;
 b=zGNP+8EhwEKuwfmOFFE3yHUztBsNCPrdALU/MMhyvoBKgxNVKKpQ24FJfVWVN4tsXf
 VbXGUZunn7Y3P/u83zWHTtz//vvLRm282Bp0JRAJRoi8pjARkyRo74UcoMTxpI84PXKo
 +5WPQApz1hbtMuKCcgWu6inbeaxjWUB91J4BDedp9Lg6/SqPd3KeZq1DIl3qxnyopVLH
 n84sI0CmTzWQY1X4RRIb9/GJyIq2f3qOh5LLDr1DLpSu/04zPAIGahgtSQZyl8lm/28x
 60vbnSREjrVBJkvVrQP0KFhxB0BeN2WH1Qk9PJTgP5CiaDKRVfrMpA7XESvDHA6v3CxQ
 NQMw==
X-Gm-Message-State: AB4q+uHquTMwUTY/qv2DsvOYISnExtmjK+VRdevGnKd3J6ej2QfnqW9W
 r/8oxrzBBqKmVZsRTydouxTUmWTu21gZ3WeVlnUPyC95SKy5+xA+tC/Mqx6RKgzpEPOIip6n970
 fYwn3yx1q/SeALZ1NrqVWM7BI7uB+KIhNsLc1yDelPTNxRWO4Fcqmrzoxow==
X-Gm-Gg: AZFdTZeiKrF+EHzEkGwUBJLNzbKWPEymllh+8JqrQUUBrJuoYmrg2DbhDlVqfGIdJFv
 1ZOets7MggqwMpICWxGBMNzP33rdsNg3lG3BOLQK08muDPrcVrx4V70d3MA7oC0y64OK5A8b/Ol
 VIt9UMm2V+rBgrpak/QNPF8uqBDdXkLD3IzDKE1d3A8dVcBHKDEVBRJoFYlPZrXQIAE8WvO2//b
 s1e4yZQeFbTmOF4d0cE/mt/SkENpwtgrIVxoo0s50xJKxJhhccS3QlRbbnlBdVbche+fwBuTPK3
 ni9+ofWnCc+m9FkIi9dHD3fDQ5Y51wMP2kAzNf7wk7Aj3mswhX+GoImnSTSi9+8Srn0Ri/X9bsC
 Y68JPLiYCou4CmHPuPB0eXm1NLBp+2amkGraLK1EDs8qWJVHh6yinD1Sryyafgya8SZ38TSCX7f
 xn5bXke8DujRs2p7Zaq8DuCvnarWOjO799/Yu8kHHt0wM=
X-Received: by 2002:a05:7301:5091:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-389bc354ed7mr6160702eec.19.1796919848683; 
 Thu, 10 Dec 2026 08:24:08 -0800 (PST)
X-Received: by 2002:a05:7301:5091:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-389bc354ed7mr6160682eec.19.1796919848170; 
 Thu, 10 Dec 2026 08:24:08 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef2683fsm22325534eec.9.2026.12.10.08.24.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 08:24:07 -0800 (PST)
Message-ID: <9f80b5f4-e793-4f14-8006-185dd575b05a@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 08:24:06 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Peter Maydell <peter.maydell@linaro.org>,
 Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: qemu-devel@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Yqks1tb9V3VNNutpPlb8co86i6kvh71S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6IfUUuIrVhrE
 YPZV1VX1DXRnW1AQiduNphjwhzwbb+ZnGUAnVxmhHh3CMMQtMKuL8gDeAKWA4OiV0hkojSGmwO1
 evI4EfzAdJZgLkMcDRju9CL4LhE2W6Hv5RHDyr+PS+12d49d0M2m7ozNwTL6xfiP8cDdUSKSzP6
 PmL0Bzn6K52wviOLyh+WvnAKHfBIRtOqB+Et5JPVhDVxnMzELmT5Ewugu2HdQkx8LItbRRdr5/F
 Jee2HCWb1GNS6fR+qGIk0+K397Scscan1e2WtrYvAc1YlAwi447StcLFbNiCoWWMxnt6Mpw5XBY
 dPtXZWgWehPgu0e6LEpIOVkKjUTmOHJuiMwLnzsNZKbwbGBw/bU4rjP1qwpFBhKVqtJ0+4Ml2da
 TzO3yqOpy9caCewN/9oy4rrXiz40aitMHVUpPmxhNjhgRrumdDJzPQ6d3fJeysuu61BI6VCAt1d
 0I9FZrW6RzdcE7NNOYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6dDofVyIFA1N
 Gz/dFSMSwGqKMZfYpTUQbRTJarNL0GTaRp2xCMKMVU6jg5VeGG6tKoNS5qud3iSw2lwjVodbt9M
 YxJC+X4n5yeEGhG4JD5mHsKzF671irQ=
X-Proofpoint-GUID: Yqks1tb9V3VNNutpPlb8co86i6kvh71S
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ad229 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=64Cc0HZtAAAA:8 a=n5vXyMS_RtFEujwECKoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 2:26 AM, Peter Maydell wrote:
> On Wed, 9 Dec 2026 at 12:25, Mark Cave-Ayland
> <mark.caveayland@nutanix.com> wrote:
>>
>> On 08/12/2026 22:57, Pierrick Bouvier wrote:
>>
>>> This series is the first step to remove address_space_memory and
>>> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
>>> there is no notion of global memory anymore.
>>> The long term goal is to get rid of get_system_memory also.
>>>
>>> The plan will be the following:
>>> - create a private address space for each device access global memory.
>>> - When device is non user creatable, pass global memory region as a mandatory
>>>    property. When device is user creatable, keep a fallback to create the address
>>>    space from get_system_memory().
>>> - Once all the devices converted, we can add a safeguard in get_system_memory()
>>>    as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
>>>    global memory is not set, you just get an empty address space.
>>
>> FWIW I think that this is moving in the right direction, although I'm
>> interested to debate whether each individual device needs its own
>> AddressSpace.
>>
>> During some of my previous modelling work, I've been thinking about
>> whether a BusState should always have its own AddressSpace which should
>> be inherited by each device (DeviceState) that is connected to it. This
>> was in the context of PCI and ISA buses on x86 but the same principle
>> should apply everywhere.
> 
> I think that where the bus we're modelling has a concept of "devices
> on this bus can issue memory transactions", we should typically handle
> that with bus-specific code. We already do that for PCI (usually device
> use pci_dma_write() and friends, which work by getting the AddressSpace
> for the PCI device using pci_get_address_space(); the AS is set up
> appropriately so the devices (ideally at least) see what they ought
> to see.)
> 
> Where the device we're modelling is just something that can issue
> memory transactions and isn't on a particularly well-defined bus,
> the best way to model that is for it to have its own AddressSpace
> (initialized by passing it a MemoryRegion* that defines what it
> can see). This is likely to be the case for anything that today we
> model as a SysBus device. I think of this as the outgoing-transaction
> equivalent to the "expose some MemoryRegions" interface that these
> devices use for their incoming transactions. (The way an SoC or
> board model can wire the MRs up is very roughly modelling an
> "interconnect".)
> 
> And for a lot of bus types, the idea of an AddressSpace isn't
> relevant: think of SCSI, or IDE. So baking the AddressSpace into
> the BusState base class is probably not the way to go.
> 
> (For both incoming and outgoing sides, the support code in PCI
> is working with ASes and MRs under the hood, and providing
> bus-specific more convenient functions to the device.)
>

Thanks for the insight Peter.

Regarding the current series (and its concerned devices), do you have
suggestions on how to make it better?
> thanks
> -- PMM

Regards,
Pierrick

