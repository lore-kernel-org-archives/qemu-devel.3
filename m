Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF165606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz7hXvm0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nf/sgmA9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ1JR-0005fc-Rz; Thu, 03 Dec 2026 02:33:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ1JQ-0005fF-0c
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:33:04 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ1JO-00072p-9h
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:33:03 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B36mwYX2592076
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 07:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 t4JmgVMRIvI33fGOM2Yd5Hndbm164VaZRL1cat0k2zQ=; b=jz7hXvm0Fblbb0oZ
 2UEbRiaTA57K37daAn4ciAN2uZc2vp2+H750955IRVGKhnDa5teTooUK16wH1gGw
 VlLTml8pM6nzh6uAjMc/DaZOcoL4s+V5GdxK8AVONBRhPO54c4gzmqiVtBR1rJWt
 vkC7gWEPlSiVVYx9cc+Ur4wet3yrpu9eehDvMHVyjG51HiN3VudZV9PS+Im2ez8A
 kn/Cpka4rXQNgSJciIh3jxIXSlxmXexUM+b+hUOfg19TMdCmBgQOhzJ9hOhuH/uq
 Q7fsRKxXP4QUmZjNvfBg4tGW0LLD37WPJQAXAoKXgHHHJLEzIa8Wn7VSCSNCN9tQ
 AzyE6Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g405n9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:32:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-99c47fe8cacso10162222241.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 23:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796283178; x=1796887978; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=t4JmgVMRIvI33fGOM2Yd5Hndbm164VaZRL1cat0k2zQ=;
 b=Nf/sgmA9aMu9X3LvgZUWRbAfITdJp7C44I8+19YoI+sd1aO2Dy2Qmq25E2jf4GpLW4
 jtYgLpzUMLWq8vgTQ5Q9oL3LdIe9fo+Qelf1X1/YIIzfR0POwl1qZ51SeZa1w3ysRr5b
 NbKNCXWcEssD77KA8jsGVLKR9NO6SEzpJOLLgKqogP9dsek8khXV2NOb3LmZtZsBavvY
 AxSgYCgYe77DvFpZgsl1UwBWVaGC1El/i+uf7F+sqQpSQjJpTeKciWAl1Y8kpiDuVoWE
 EgomXDGqBrWUJEhIzQ2dlYCrgH3ojvsxjGM+77eOHvY9NjSRQOLXdnXVjEhQcgHn2HNl
 2Jjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796283178; x=1796887978;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t4JmgVMRIvI33fGOM2Yd5Hndbm164VaZRL1cat0k2zQ=;
 b=R99mbGxKOoW8Zjb7+TMrrMsox0SFvbYAI9lmsoNegZIWc5RHX/YpRLYW9Rr/g5aJPh
 S0cF6ECYhRPkQ64Rc6kPpLuzo1WtvGUiTyEIHyeoBLBCSaDIqVWW0L+P4p3akPekGjni
 7x9Rg/fZX7S9MSfaOuFeziblT0Tx7UirC6GF90BLg2nS6SWWxkCOl6mnF5lE7h+lqzXU
 nj1OkJFaHzcZEV6j1YTT/YgAqPVZEpLQbRLqkEvGXf127/qruZlQCnBrXgeh2Nj58KO6
 0mKO6wLhr44N/8NXVUGFntRjmkPTRN6BH2eMKLyurMzy6/2vzwQWmgB6+J6k4mF2GjWX
 LceQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHkdAJ2YNoXk9qn3hrSJxiXuGFIW2djB659JkIO01q/eIa163sYqzt6tcjgk6WPLDlmDbpCIBIy9Ua9@nongnu.org
X-Gm-Message-State: APuU4Z9PJOW2NHZ/OnBg+XCnXOmOuCaH4nnqkRPQMDQjDzJIkXYSAlWd
 wOZ39d7CXPI7I3KWI4n27C/2MDvk5LX1VeLqVDo7b+ykacxfCsm7ZhawLdBHeKe3urfNL6JtevT
 GTTjhSDoHNibsxjhpZq7pvM8natpdc1T9ysZXbytDzwW5zJIdSqqTSjZiGA==
X-Gm-Gg: AZFdTZfzS0jDEFuUQSzJ5NXrl3DoS6fWdP9jXpsvwVOwiBklULSgBuLV7havzptUvHT
 xZjgsswZNkYBYnraKr6kMSWrdpd18uc6qQVdSheDjh00osyT8FEPW0l7zi4cWMiA11+Moa4sQhu
 fjg+EXyJQ71HGuHvVX9+4IMoBufRa4wg/80Mw6Lvg83p8Be15dIzh1rZgP572+Vao0F8CA69loD
 dP9dJ2iiLZI0xq9B3S1fPf5JafmBqULV2YU9aQm944yErcOGQFDb4tcK4OujsymLyehUf0fqSbO
 3Uu+ztnC74Jto9OXbo1F4TJfX29A2VjaCAViCHy+Zru8rPllKrpobEadMYIOxO2PbXcEJs7C4eq
 lxQgZuRG5YkBmwgC7NnBjNbWSLehOAl/Ha4mPjI1I28YSHuTfqItQiVN/JMBGRlM1vyAKeabBHj
 QfYcAalQ==
X-Received: by 2002:a05:6102:3f94:b0:7cc:2674:b78c with SMTP id
 ada2fe7eead31-7d739391bf3mr27313231137.7.1796283178451; 
 Wed, 02 Dec 2026 23:32:58 -0800 (PST)
X-Received: by 2002:a05:6102:3f94:b0:7cc:2674:b78c with SMTP id
 ada2fe7eead31-7d739391bf3mr27313213137.7.1796283178000; 
 Wed, 02 Dec 2026 23:32:58 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ceb834dfc5sm4092980f8f.40.2026.12.02.23.32.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:32:57 -0800 (PST)
Message-ID: <76de0429-b03f-436b-bc57-8aeeaf8eb9fd@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 08:32:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Can xenfv-4.2 be removed nowadays?
Content-Language: en-US
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Thomas Huth <thuth@redhat.com>, QEMU Developers <qemu-devel@nongnu.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Anthony PERARD <anthony@xenproject.org>, xen-devel@lists.xenproject.org
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
 <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
 <aw6UY3GpayzOM8CQ@redhat.com>
 <f6f8c821-5c8f-fa39-08cb-d6abfef4c5b7@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <f6f8c821-5c8f-fa39-08cb-d6abfef4c5b7@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b111b2b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=LSc-BS0dPzDuajS63LcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfXzKhPB4IIStCb
 tMvL8WEVJoamLk8SVReULzvKFHJ2cOZZWKxzbVMwOyiop7/v6NXuDkco8EZwFAgG2qOh+mE9nEZ
 cpaVBLPkf1lJRy7cozWgwl46WoeIOeD0ny8UepcmRGvQp3MJ98+pEqcLb7XIuFgIDx3g9xtGOme
 4P8733wD2NLvms8Eo122R7f88Ea5VCy7dqAATzS9/7Vv+Go71mv9llIFa4JIXrBsSSLIQoC2I7Z
 H5AZbehlQ7audl0oGcPL8s5+ze7guZySleGhnNZUrgUKvsCvuXN77jm4yGFcQz++ikduHx+RyHg
 EBACDjqCCAL6PhYGv8z4y+CwvLekp+IIuOl8+CeU2F808V692jsG/KYvm9FXZ8a7ILJFVOPIevV
 BG3XSlp/wy/iqBhNSIUO08x210+efDtpABfrbfV8ZKKbFP5P0Vvpkr06pPW/oGJD5FFUWxKdY/L
 p9qMenpK5pCYM1B4FsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX3X1Ngs+lBuMt
 ZHN8Ss4J/nVJlZTrGZP7Aa6gOULPSsxW6FH3f5yqDUxuOQGuo8KGQGRIW/9Yoitr/CD0ay0lidP
 vgvikPTBrlnSg1j7yOBc6OCBVB+kE84=
X-Proofpoint-GUID: bISRvBbdfjJufF_h0Pl7MvgYxzivxF6U
X-Proofpoint-ORIG-GUID: bISRvBbdfjJufF_h0Pl7MvgYxzivxF6U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030029
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3/12/26 00:27, Stefano Stabellini wrote:
> On Tue, 1 Dec 2026, Daniel P. Berrangé wrote:
>> On Mon, Nov 30, 2026 at 04:28:12PM -0800, Stefano Stabellini wrote:


>> Compared to the regular i440fx machine type the only differences
>> appear to be
>>
>>      m->max_cpus = HVM_MAX_VCPUS;
>>      m->default_machine_opts = "accel=xen,suppress-vmdesc=on";
>>
>> The default_machine_opts are just syntax sugar, iow, from an machine
>> ABI point of view
>>
>>     -M xenfv-4.2
>>
>> would be functionally identical to
>>
>>     -M pc-i440fx-4.2,suppress-vmdesc=on  -accel xen
>>
>> The 'max_cpus' field is used to provide error checking on the -smp
>> value, and I would have thought the Xen mgmt tools would already
>> sanity check the CPU count before launching QEMU.
>>
>> Unless I'm missing something else that's significant about 'xenfv',
>> it feels like it is redundant and the Xen tools could be updated
>> to use the standard pc-i440fx machine types, allowing us to phase
>> out 'xenfv', after a suitable time has passed to allow updated
>> Xen tools to deploy across the ecosystem.

- TYPE_IGD_PASSTHROUGH_I440FX_PCI_DEVICE is used when
   xen_igd_gfx_pt_enabled() is true,
- xen_igd_reserve_slot(pcms->pcibus) called,
- pci_create_simple(pcms->pcibus, -1, "xen-platform") called.

We need to add "-device xen-platform" to the new command line.

No clue how to setup the IGD passthrough host bridge / slot reservation.

