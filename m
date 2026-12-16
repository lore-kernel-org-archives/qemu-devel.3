Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9833606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMq3kC8x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pv02KhHO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdykj-0002Qw-Sr; Wed, 16 Dec 2026 18:49:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdykd-0002QK-2v
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:49:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdykb-000200-AT
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:49:38 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6jDU1411209
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tPk2Fkq/2biDDRzeDFmjFCi+EHOO+EaqJ00NDcqcE2E=; b=nMq3kC8xeuhrhtKX
 YHcXpqnyiaJkUuT15VdoDrQ8YAA0uX8LPHVBOcJtXtGkiWuSinkR61j4ay8v/NL4
 PNdNFsur+o0oJy9ZX9Zbu27vfnEWgs0GGvLtwi1s0ZxqSI5QpdhtVT+V7NrAihde
 jf7aqH8s11HN3n2zkNNS6EoOCFd+AnVVK+hkpTTT0lArCAJijCXT2pGhysdPmgKh
 EgaTPMTCJSg2Lp0iI3uk3dZOZmY1WOP1MxYjOr98EW0lIpawNqhsnspS3PFGW866
 KQcfMtv/i2LNaRaN6t5dYYzaGCDz7TxL3TpSeEAv2JkqU7ONmFdLMZ73brfeb3rE
 94Qv5g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kcx1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:49:35 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b608b74904so120985c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797464974; x=1798069774; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tPk2Fkq/2biDDRzeDFmjFCi+EHOO+EaqJ00NDcqcE2E=;
 b=Pv02KhHOHUsqPYEa3P1N4WS157nC9JHTWuqA8dsqjP0wNIanXPZJDk2+KcbFeNVxs7
 w89qHC6VsrE6iTc9ZQdUqhfpRXNpfUAX6C6iQg8ln5Ex1yJqnVISwKRZOBrL48YvkF5J
 nJfffOFAoOpnylUZRzcaO7KmuTLV51IuSNzc91wTWnYhZctK7WbSeZ5NgG1molZAbbuQ
 gI/E+RxEzJLPQoTzQWrk2dIXYceEoWii6OlSkDcOBNXqX667pBC2pj5qswnGqFLi/Sg3
 0PG5K9wETnCmmgAVwAKcV7uKfz/jJEXtW08RvH3/1SQrZEQ1Biftx+DwnRfXHka7Ysqn
 4PmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797464974; x=1798069774;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tPk2Fkq/2biDDRzeDFmjFCi+EHOO+EaqJ00NDcqcE2E=;
 b=pUiWEjo9qejliLfV32bjpVv6DsBC9D2Gh5tdvGV6TF4i7XvJnLwY/f99FukZqe5WSx
 +Od5Cq62eTZ0HkUZu11hpT+O00Ttv37DJy230q5ZIozGjWP8V2vfDholOn0c0q1IARXV
 XZHV9ZcFtcYKDdFwWzmnn9MQqWqh8JGn28SkhkBzQrtTmVl4P3d2t/wUbEbp1qBmEzyw
 XL6fsOZlq3tE24ckKe085225/OtE6E3hntp/+lcKZK4Avi1QaDmXgQFFhQRSD8qRNh8E
 rJMjiR8aoKsNpiUpj7OINxJwwgQFcqlyFGfVVEwRY9kbEaxN4pPqRaeX7XVUnGQ9R00T
 Pong==
X-Forwarded-Encrypted: i=1;
 AL+hErGtd7ACjc7lcMIY42MofGx4GazHv3tZx9R8Mfv8yBpiSqtnNdLv4uqdrkuD4SXzn/J+/yuV7PzxYohT@nongnu.org
X-Gm-Message-State: AB4q+uF7o6FvrsPOvosOYv3d5lqxaUyeeJzF9B81z02lzyZr11QFEUCm
 QEoxT/wlG4aPiBc5ZLcRl85XCH1cL6rmww/InH1+tyKPBDcRzmjJKyvOPpfXDtUjr/wcRr2U0I2
 kXE1NK5bJ91iohx9euvUqkTmc1H4mYg7gxb1zkB0gzlKsGsHReBXdHHoLtQ==
X-Gm-Gg: AZFdTZc8XYzsVKtrY+vvGsx2u4j2QOwEwldpTEsClYfOSRmcl7tnipFm4mVIIBA5Aes
 ruP9px8+rHESrH9K9iPRfk8jtNGnS++zAEpjBTvXBiTROkWVBjJc+l1/48bMIQRxqhZ1+jKe3MY
 cz7VmImB7jehrIX2H8Xj/Se6UHtifczagdehWbDUdF7ReAgBSdFz3Loy9BIVeTjYrlhFSlmTJnf
 OzhD5l4nJQ41GozDfmdoKHnGr6sKjSI+PppNokU11NGKEw4WOD0F5/CI7FOpDmfBHHNcpTHc5yZ
 HSOZg9DtG0Q+tYUtypbRRNDY3dWPjP6VEMu186vb5D0Ge02+hIZ92ysdrpIqm1VCTWZEbstknMO
 E2VD4EHmqcVdojiKCAgIhMaaNI6VzMxTOHNCwsLpVhfSS31gnmktQZwYfP1bAASxh7i357NnJez
 H97JCpOy0BSwkIydocca1hmoIPJSBpT+wxnCREygqpGpnyeutCdnmovw==
X-Received: by 2002:a05:701b:464e:20b0:1b7:fa6e:d8e8 with SMTP id
 a92af1059eb24-1bbfdb93218mr23255c88.0.1797464973825; 
 Wed, 16 Dec 2026 15:49:33 -0800 (PST)
X-Received: by 2002:a05:701b:464e:20b0:1b7:fa6e:d8e8 with SMTP id
 a92af1059eb24-1bbfdb93218mr23220c88.0.1797464973020; 
 Wed, 16 Dec 2026 15:49:33 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a92e5sm13809628c88.8.2026.12.16.15.49.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:49:32 -0800 (PST)
Message-ID: <6435b3ed-9ebd-4753-8cc8-96907b11ec69@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:49:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 45/49] qom: drop the 'is_available' callback from
 TypeInfo
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-46-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216154249.1633998-46-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _i1tXGMDiUM0k3hw6xrbuSM9gXkDcJhL
X-Proofpoint-GUID: _i1tXGMDiUM0k3hw6xrbuSM9gXkDcJhL
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b23238f cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=rthXEgwDb10q6xcp4BIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5NCBTYWx0ZWRfXxdkBAz9jPpbX
 b65UHlKahFidZ3EzNgzHOkcCb98eVoy1FPE015CncLCe2GCR6esCyrxh5btQyFuIluGW+e21DAb
 ag4WD86Fkl8DE8yXAnsgXfQGO4RL5l4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5NCBTYWx0ZWRfXzS0TJJjrwqsr
 t27DI1VdSWsiVAH4QtdHe2FeWmPsCrFQPxGed/Aavu3EGCDuu/xEIwXmL0SDFxoNe0s3KgK1dmk
 0RMSPYdTZUhd4e4IywqiVAQzLpNTEqhs0iXR6NZ8fEa5HV20ruSbXBOBOnctUauTypvHx8LJZIY
 Ct452BlGkX+8yxOKbDTrqgHySZ7d75/3bQ0Lf0/6D6ZAE4f4lalJ/Si0j9NVyYHIf6J45MF8sow
 CDRiS9vZMGHWj15S3SzbaSi2QrJfJsWhbk2x7noO4YBuoEzT+MTOmS0GthVdUtbjk7dlcpJg0Fd
 Q3YifbkJFsUXyQfUv6/w3KaHA40D2KRfbp+sOvWFUFipwtqnekG+TG19tKnw+eDjGS6DVJgnSry
 IXyK4nQukTp7lLxB8rGCXbxvJlmMybXhz9NEMgMY2qJyAWjS/oEdjXUoDjKOv0J59m/gEbUKJmy
 ctQz/yFp+38VPn7xh/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160094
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 7:42 AM, Daniel P. Berrangé wrote:
> For the purposes of introspection, a binary must always register
> all compiled in types (classes). Any filtering of what is
> permitted with a given selected target should happen at time of
> use/query. As such the 'is_available' callback on TypeInfo is
> an undesirable design pattern and with Machine classes converted
> it can be removed.
> 
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  include/qom/object.h | 3 ---
>  qom/object.c         | 4 ----
>  rust/qom/src/qom.rs  | 1 -
>  3 files changed, 8 deletions(-)
> 

https://lore.kernel.org/qemu-devel/20261216220106.1475167-7-uverma@linux.ibm.com/

This example is interesting, as it's not covered by .targets, since it's
a combination of target + host + configure. The subtle thing is that
--disable-kvm should also be honored.

Any idea?

Comments welcome on the thread.

Regards,
Pierrick



