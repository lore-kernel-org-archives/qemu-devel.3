Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A2B606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwNWnbpc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFnO9pHt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqfW-0001y3-ML; Wed, 02 Dec 2026 15:11:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYqfL-0001wi-NS
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:11:01 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYqfJ-0007g4-Mr
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:10:59 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2ItlPY644357
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 20:10:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FsElAu12OV+qqsf+2Z6u5SxSelznfJade0BFJAnIm00=; b=SwNWnbpc2BePnFUJ
 tDiRg3H5QXLDlB9h8Keo7kUqQIvbINDDBRz9Oe6Ab0pLxnQ3OCpL2xzAtIqSvc2t
 Mt9MqT7iPdQ7KnZ+XxUyWPmbMWSASZ4dw4alPv38vWEnLr2zEoIA2IQnnH4iY8nc
 GEkegLt9xAKFkSuxYjdlQFJ0iCV0Lmxs4mRbHWT2Onm1xSDL9RY9WP1yjfStMME8
 Yo+rIsfnbJR3TLEZ6cfvFUX6i3iTrlEk7anRgqwoPDX00a1P3KBtpjXsdnbJ2IMX
 NxU9SHs3L7X0J/fZ9hUikrE2xUFTCFhtS2Zgs9Et0XALpIUxwzT4jRjTy6HOV3ux
 q71dyA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx2d9x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:10:54 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso16541236eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796242254; x=1796847054; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FsElAu12OV+qqsf+2Z6u5SxSelznfJade0BFJAnIm00=;
 b=GFnO9pHtcS37aLaIQUAHFZAw9W0+aNx1FD+hdp7H0gyYTK12p90hrt/UpNFqlSsFqZ
 4/IPQlku6dr2tX9/HagcX+WeJSjgmPN21+zAqO/KH66eY3vNAt3UvovzOVTtclMRs981
 ef1ssGSWsF5uHNeabgASIFN5BhziHmMo737DDVAOeHfQUmHGHTQEiWnuhTod+4PaLvbt
 q3WjIT5GvseHXOsVDlKQRI0lXdBkJVW9noFXWyZEqE0kUtrDZBvgHZxtfCxx+iuJurHt
 iBigN4/Q5ngZuE8BoL19th0Vl334p+Kq5ZP4v7jSHYc1ko7dgjE3OPW7n6atJpRjkNPE
 2QlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796242254; x=1796847054;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FsElAu12OV+qqsf+2Z6u5SxSelznfJade0BFJAnIm00=;
 b=H9VZToyB6pspRup7DtV7+F6VEyqCiCxinqNmfgb1wPjAYMCY2GJj2tFulYpF777+yx
 xQM6wWcBX4wfbx+uuR+1qifLkZ3f7A6+fbdwlRAL01dqDWx8unkdZursJOR/7/17xDaU
 qIeCOdgi6J/xyZ72V9/7P7y2vHBOwBb8tmG/qG+mmslCegJ1qkK1/zjYmtcpd3iG31TC
 nXSy2gS1ttow6OUMqNv2hagqxdG3AJxIf8v0ARZdk0zQljQb/FW0c6X3p3c0Sr6tquq9
 jmdbXj87g19l0q6tsjhjNRYAoSZ30KGetElN7tCgwcKWxzP281T/ABHvWxtZ1rsUP1/E
 YbbA==
X-Forwarded-Encrypted: i=1;
 AL+hErESWv4E4Umu9uYjXsXi3L6Ke9vFTkZ1xL4hVos55hsTFReaRNrBsqZp15q9kdAdUAeAO20WabneuKCh@nongnu.org
X-Gm-Message-State: APuU4Z9H1iWdQR/1f+EUdMQ3L3pSrw9uqXz3xGKWru57r/lwQ1kjm5Vn
 POzzqdsx89o3zE3VtgNNrzLvl7g2Ezi5gNYF+Z/d+gpp1ws/f4ZcC+wy9D6/TQEZmpoMZXugqbq
 jnEj7a+2rory6SQWQSidPe52CSkzkGReiabN4+nw3S7myIK5HFQYbybH3pw==
X-Gm-Gg: AZFdTZciUs+g4qdo8yLcq/JHT+bM5Xt92uxoXraXCxnXIdRdp664W6A0RCsvArqeIEl
 B3+PoxrIebeSzkaCu3wlHuNDlW5QmwzhmehGebq+XBGNUEkJYYlTjowmWkDF2hpV9EdEeq97QkT
 nNgMs1O+sv9dF9lZqNwGGYyKDLxaJAh5avycTAkMjhnpiRsBVu58kerv6h0+q6irjA0MiU4Gp4Y
 isronCqFC0vxRVfJ5P3wLjTvipuGdrgTu8InMFndvnPzMHEHJmsVp6V4+6nG7ufNeYcFbKU43AY
 AaTLWJlBwLv4FuhqCceIRyUf2aGHywpgsGRLDWrIMp6w4MTIY0gkRaMHbWH6iJx3usyGDhtZ58s
 05TyFWnGcaMVkQGtwS8wWO6evPZwk4JuauANPvNpGeVqkj59lOsjtaF59gNO1dgbjnpDUvXVGKS
 0bBi0ghrLzNdTiv+mDyoLkazwe2ks3NKUp1rzBsEWYkA==
X-Received: by 2002:a05:7300:1c1b:b0:386:9d31:2d18 with SMTP id
 5a478bee46e88-3869d313208mr33327483eec.0.1796242253743; 
 Wed, 02 Dec 2026 12:10:53 -0800 (PST)
X-Received: by 2002:a05:7300:1c1b:b0:386:9d31:2d18 with SMTP id
 5a478bee46e88-3869d313208mr33327454eec.0.1796242252823; 
 Wed, 02 Dec 2026 12:10:52 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3866f299d0bsm106430074eec.19.2026.12.02.12.10.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:10:52 -0800 (PST)
Message-ID: <02286c4c-3bea-4f90-9fb6-ee47677bfcfc@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:10:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] docs/code-provenance: Use of AI-generated content
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Greg Kurz <groug@kaod.org>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
References: <3792703.R56niFO833@weasel> <axBa_sfgClUb4B6Q@redhat.com>
 <3714435.V25eIC5XRa@weasel>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <3714435.V25eIC5XRa@weasel>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b107b4e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=lxec27fA8M2HgrcuVTkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 7TuY380LHGuphGt_tDGVNP0JVz0tRtlB
X-Proofpoint-ORIG-GUID: 7TuY380LHGuphGt_tDGVNP0JVz0tRtlB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4MCBTYWx0ZWRfXy7Phk95URYgA
 Veavu1K+yfRlldJlZMg+RT/stjMOAseHz7DOna9jJti01mdQhfi0pwrUdVJXOwlzi7QxJ5lXwyu
 LzFID+6Sy6m+g3HHk1i+iWy3w67R7tM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4MCBTYWx0ZWRfX6/dNbR/BE4WT
 JAGZVluV1eFfT/83K7LIo/fVZxMlnUjbSWlhEjgXZspGwUL80w/7EzIXDMainLEwJs8j1rBQNdh
 p4aySj0JcPPlYqlHVtupbirzhXE9PTgaeAzJSpSnt5gNIesBWMIxDylUiwxHIx6TZexnr0q2RKb
 PiOG026zk583E7eAy2/v44g6LIm15VQHuSXZEC/vs5YCpEp6Ui4ygmnpq7mus3+H/qFvN/x0OkR
 vydvUJxGxdTsa7s59mLcmwMdMCVEkFhTgzvW1jZ0zESBR82pw/KpUcAY/7FegK3QDnrPJzAHBUz
 Xci1XhNLukrPpuWmnnj6JaCOjyTHDx9nF1lKt40DiRCM+HGItnyl4XzgrHec9nKotcvTdgYi06d
 vC8EWh+L+MxVICsWYsSdspbMovkTMpoPSNLCvg8nhWn366KwbnPw0f5Me7aphOgjQfqfbI3wqz2
 4R2xbXrEmOs4SuOAQCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020080
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

Hi Christian,

On 12/2/2026 11:31 AM, Christian Schoenebeck wrote:
> On Wednesday, 2 December 2026 18:53:02 CET Daniel P. Berrangé wrote:
>> On Wed, Dec 02, 2026 at 04:48:16PM +0100, Christian Schoenebeck wrote:
> [...]
>>> 1. So right now, QEMU submaintainers are told to throw away AI generated
>>> code contributions, and re-write them by hand. The problem: that is still
>>> *derived* from AI generated content.
>>
>> There is no requirement/expectation that maintainers re-write
>> stuff by hand. If someone sends a AI generated patch, it should
>> just be rejected.
>>
>> I get that if it was fixing a valid bug, you might none the less
>> want to have a patch, but that's a separate matter, once the
>> initial AI patch is rejected.
> 
> But that's exactly what I do here for last couple of year: processing bug 
> reports and make sure they get fixed. All of them are AI generated nowadays. 
> And that consequently means I must rewrite them by hand; fixes and test code.
> 
>>> 2. The conduct is not even clear on what "content" means. I think the
>>> intention was "code", but the word "content" legally includes bug reports,
>>> analysis/debugging results or any AI generated data in general actually.
>>
>> "content" was intended to mean anything that gets committed to
>> qemu.git, as the contents of git are what QEMU distributes and
>> end users deploy and what the licenses apply to.
> 
> I know what the intention was, but the way the current conduct is written, it 
> makes more harm than use.
> 
> And yes, Warner made me aware there is a new version of the policy by Paolo 
> in-flight, which is good.
>  
>>> 3. And at the same time, submaintainers are asked to take personal
>>> *responsibility* for accepting parts being *derived* from AI sources via
>>> their "Signed-off-by" label.
>>
>> Yes, adding your own S-o-B line to any patch indicates that you
>> have blessed it in accordance with the DCO. If you have doubts
>> about a patch, then don't accept it, or ask the contributor to
>> clarify.
> 
> I have no problem with the DCO. The DCO is about the copyright being sane.
> 
> The problem I have are all the vague AI restrictions (their precise wordings) 
> that were subsequently added on top of that.
> 
>>> Keep in mind: even if you fixed the conduct wording of what was actually
>>> meant; all AI assisted/generated reports nowadays include code, and you
>>> have to look at this code to a) understand the issue and b) identify
>>> false positives. Often that code is even directly within the report, not
>>> just as an attachment. And by just looking at that code, any code you'll
>>> come up with, will be "derived" from that AI generated code.
>>
>> Merely looking at code does not taint you. That is an extreme view
>> commonly promoted by proprietary software companies to constrict/
>> control your ability to work.
>>
>> If you're writing a patch from first principals, without directly
>> referring to the other invalid patch, I see no problem even if you
>> happen to have read the original patch previously.
>>
>> With some fixes there may be only a single way a fix can be done,
>> such that your new patch comes out essentially identical. That is
>> only likely to be the case for code that is so trivial that it is
>> likely not eligible for copyright protection making the whole
>> concern irrelevant.
> 
> Exactly! And that is my point, that the currently effective complete AI ban is 
> completely irrational: I mangle bugs, fixes and test code. None of these have 
> any potential to violate copyright of people outside of QEMU. Most of these 
> changes are so little, that you can easily argue whether they would earn any 
> copyright whatsoever.
> 
> But the way the *current* QEMU policy is expressed, I am already in a grey 
> zone no matter what.
> 
> So at least from my side, until that new policy version proposed by Paolo 
> lands, I rather consider stepping down and downgrade myself to a pure reviewer  
> until the policy gets updated.
>

I think the (simple) summary is that if you are not ill-intentioned and
code looks ok, no one will blame you for having integrated a potentially
AI written patch, so don't feel scared as a maintainer.

If you see an patch (AI written or not) coming in that looks bad, ask
people to refactor it, until it's good enough for being integrated. Our
quality standards are still the same. Personally, they are even higher
when I know an agent can refactor the thing for "free" in a few minutes.

As least it's my understanding today, but I might be wrong.

It would be sad to see any maintainer feeling blocked by this policy.

Regards,
Pierrick

