Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEA3606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B++lTtf+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c3dcb5ib
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4j5-0007Bd-SZ; Mon, 14 Dec 2026 07:00:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4iv-00075K-0m
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:00:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4is-000442-Ju
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 07:00:08 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHI7n1197320
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 f5q5hW+vAkYhkN3Wf2YDiY+f9wIXeZAFsj+RYF9bZ6I=; b=B++lTtf+4tZJ52Z8
 F9IOt/xkuKIM7spXfTDAhrGPqsBfuEHE1i/i9KMDrTmVN3tQyhFNZqsAMwofj9Gm
 EjoBnAIzU+ttRmKbvqnPgW6Dlxk4aQ4p/EpWNNS9Qf26U1vugB30BETLCE0bSJWI
 4jP1OuCDSwujMPrZA7x6CcdCfhs7Gq87yf/x2KJlyh5k33PEnKoIt2gHgM/UtkG0
 kIi2U38ScH3QTCEFMsloRqwfOqMG9wZk0iBZ0Cuj+o+lTveGZLLf4yHtWmlDUzT6
 SVx+3GB26XEpACIPN5icBky+XK5O1hPsmGQEqAQu6ELaZQiA6pFzdDRIZc2Q+S8/
 cDu/3g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f85u9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:59:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921dafa1ce6so74892126d6.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797249590; x=1797854390; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f5q5hW+vAkYhkN3Wf2YDiY+f9wIXeZAFsj+RYF9bZ6I=;
 b=c3dcb5ibJ4tadK4Za78EUUhP9jSiIrnMocgzBI/CPNgiCUNm2TDHf2QX1pm7Di9PIs
 FcW76hnsJPxJH5iN59cZK5ool2AmvRgBnYAFFLcQvxEA9wk8LMAcoThYDdJkj1XDqj9b
 efnBm6VTrMCHmm4dzQpFPdFlr/Yw3BtAyTK2WrVa95VOn+8OMxMOTELK0i+39csyDgmW
 vKxIrVkp6e3q0cBFA5RteiogdU+CfntJN29BOyc4FveLO5dG6JP4EwCWE3fc+gXuIp3E
 ncJDVv45QP+nIJ4W+XqMAeNREp4DysZG9eCq+HQaXk0ZFtKxkCgd/rgW/1JqnVPgyIgs
 oPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249590; x=1797854390;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f5q5hW+vAkYhkN3Wf2YDiY+f9wIXeZAFsj+RYF9bZ6I=;
 b=nSijHgiGTLMf71cLEapki9Y2eo2hWiVnY3j97AoapLIbdvj00WUgOk+fClXr/ZPKS+
 pkvIB/d6iVM7OXOciPuGW/1FtJejZLFkzrNNaT9StfwrKjFEEftSBtSsdXXMYABkIQWk
 3SEW/kHNqz2Y+z1+YryLxT8Shl0mWUF96t3+9kH/zE3AS9xyX7x6+fDzVtTCMRXf6+84
 25B391OFjPTkkx0+EknfmAUurEi6Vhs010abLXmjokXAZ3O/qXB4Hy5VmdlZExPJB9RB
 d00fBvGuAk+sP8ZVwbsmPmA8HVF0g4Dc/1rIQubGV6VfMkNjI2wW/U3QUBRGfsysNDxm
 /+2g==
X-Gm-Message-State: APuU4Z8gO7a6nW1JxX6UcB9ZHMb00Q3XYN8KgZepxyJPEFU5HnxxczkT
 tT3ri2EAeEs3vAevVZ2iSjwNRFgoBHwNu1Z7F/IjhblzwQuu6NY3qGs+kulGbSxvW14V9kGpW7O
 NhUjZZKkwQQy7IoldHheuHiq1wqt2rc+2bM7R2owxM8e8YKFfhyWEPDHJcg==
X-Gm-Gg: AZFdTZdfAyXkcfLmQbrtGQXdddEb1rbmPGc0YqsLxMgk30LKdwY8whoxPbn1lMLRnde
 V4YrusErDbTkS+dO13EFZpbbXG/PN6CN6C8az8TZkRWfa8ZdfFZV51gOAsrf7kt8zgfibAwRdra
 2wyMzwSwxOvdWhoXRCJFemCaU1EWJCaWypB5DVq1nV25trU8aike9RcZ1lH3hqiOEZIYnn2Ob7r
 PBFlmaef+q/PhljTeqyBYhMIvXNWifmXH/1F32/Qp0coTzThIlZUKCFWtYAJDqvo0ZXpUwD5EFW
 Q4BhGasLAY9QNCBrZ/ez1MR5YqbKeFVxOvATVq5iSKB9ylk+rWfohEnpbC33DYSlfP6iMNqEJ3R
 v3A92b5uc+VFKb8yOsluGDS5qaAla1u8Do9yUU6GbZQFefv0CSqrQAbx+OMw9WEJTJTzRfMZ/Up
 Q+s4zo86IzXTwsVRZHfQ==
X-Received: by 2002:a05:622a:5a08:b0:55d:2d49:b5c4 with SMTP id
 d75a77b69052e-55ea9e19de2mr123586681cf.69.1797249589840; 
 Mon, 14 Dec 2026 03:59:49 -0800 (PST)
X-Received: by 2002:a05:622a:5a08:b0:55d:2d49:b5c4 with SMTP id
 d75a77b69052e-55ea9e19de2mr123586291cf.69.1797249589116; 
 Mon, 14 Dec 2026 03:59:49 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm257306585e9.10.2026.12.14.03.59.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:59:48 -0800 (PST)
Message-ID: <33afe20f-794c-4d04-98c2-cf28a9808d1f@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:59:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-stable@nongnu.org
References: <20261214110519.52206-1-philmd@oss.qualcomm.com>
 <CAFEAcA8PHb2Y1ZxLQYq8ywpWDWD2hdf-WANsvRkQj-ffur+2kw@mail.gmail.com>
 <b6764327-84f1-45a6-8830-945ad6ef8b28@oss.qualcomm.com>
In-Reply-To: <b6764327-84f1-45a6-8830-945ad6ef8b28@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXxKuTlKgfzsph
 zsksfe64HqWCYiztSmW6jRxPWm1NDmwA+dbNrw10ATx5NTCo6E2RZAPJVNrmqb2CmiM/8FnyLwl
 C7xYC1EjyIz7CQuzsVueZf1952+xXDGGBss2wlOW1uoItbpRsD4tedSm4RDgntE0bRkzcOhv9au
 86wR/5+EkFRZgTAhUSMTcMi+4gwS5vrqjvyG0dXLeGBUuTavwcVRcMg8ucGBIZWuom/vvE+c0cF
 auUlu8VHFXWRD/Fa+8fXjLH79gT+yxRFYMGv0g0/ejugRVqe+gIr7cQILpAiIalADHhLRNrPldC
 D9sn+gNMp5fkbsCJioVYkz19NHA7+TfSHO0/jy39ifLui7LcY3+9w2facwrLK3LfMeQyMbGLQdd
 eQHYr58Q+FkCeEbUUcjCgwtz5cNZAibGwTkqOGlW943EsI41AoPLUpA+4P4chHf1iROfcUroNAX
 pK43uZScKR2M8aH0cfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX/uDQrrMJgfBW
 /rDVQOi05QDWWaerqPl8I/Ls9luhMujV12PIHujAzks+IXlYiEuidFDEcaYplbHAXpNhpTdcUL7
 ayvX9VvbuvdjXIVW8yjd2Je0Wnvm85Y=
X-Proofpoint-ORIG-GUID: N27os1SH6healI-j0QCDxnm9SDpO5L6Z
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fda36 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=DMn-aMo7vEVLt16EMa0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: N27os1SH6healI-j0QCDxnm9SDpO5L6Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140047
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

On 14/12/26 12:49, Philippe Mathieu-DaudÃ© wrote:
> On 14/12/26 12:08, Peter Maydell wrote:
>> On Mon, 14 Dec 2026 at 11:06, Philippe Mathieu-Daudé
>> <philmd@oss.qualcomm.com> wrote:
>>>
>>> The AGP and internal host bridges pass their pci_mmio and pci_io
>>> regions to pci_register_root_bus() without initialising them, so
>>> mapping anything on either bus (PCI bridge, device BAR) crashes.
>>> Initialise them as the main host does.
>>>
>>>    $ qemu-system-ppc -M mac99 \
>>>      -nodefaults -display none -S -monitor none \
>>>      -device pci-bridge,chassis_nr=1,bus=pci.1
>>>    Segmentation fault: 11
>>
>> Does this mean PCI has been completely broken on this machine type
>> for years, or do simple uses of PCI devices work by luck?
> 
> Board devices and -devices work when using the main bus (no 'bus='),
> the problem is when specifying AGP or internal bus, IIUC it has always
> be broken (since v3.0.0).
> 
> Reading further, my patch only prevents the SEGV but the devices remain
> unusable as the CPU can not reach the BARs.

OpenBIOS only uses the config registers at 0xf2800000 (the main bus)
and never probes pci.0 / pci.1, so I'd classify this bugfix as a QEMU\
CLI one, not trying to implement something nobody will ever use.

We could report GUEST_UNIMP in by replacing the I/O config space
handler (pci_host_data_le_ops), checking for AGP/internal bus and
warn otherwise call pci_host_data_le_ops.write.

