Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E63606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCt3i+kn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WBgw0616
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPga-0006c8-Na; Sat, 12 Dec 2026 11:11:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPg2-0006Nn-1H
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPg0-0002Yt-7z
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:25 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58bv91828478
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yFajUYY+ltGzIaq5VL6WrLXuGy8nLsHowwvxBw2ibD0=; b=kCt3i+knUyEu0mIe
 NnYrY+AoEQATdmZKjX57MtsL40+II/utcWRTcy0kCIk3EGbZBgQJrVm20mG4O+LL
 Cm4QxcZAhJu0eAjs+MxwT3aySQmlDzyyUnpv5ekL88GVgrlEhUmtb7csj44r2tBG
 FkvyI3Xd4fNDwQzUDPYqesl36ZcqEgKXrsGMc7CKWsvWanxGZauhfIG13uMFjFwc
 e0+N+USbAQm51O1xA2bArNckdqrI+4pqhCVKvCljZMNferbZHkBkVYoBNoVE2NjO
 n1QorH4P3Os/tWufHaPgrR/cd6vpwsGKeaYgoBwe59WqX769b8NZY1VdxifuI+a/
 VMGgCw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd90p1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso2920509eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 08:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797091822; x=1797696622; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yFajUYY+ltGzIaq5VL6WrLXuGy8nLsHowwvxBw2ibD0=;
 b=WBgw0616oagOETnK98tXyQc+1Ung4B3AGjuwcNAlRmUJw5PFgG7+CcOob9ib8rnc3O
 k5hL2xLFlFV0MUdoAOoGv7ObW5pnvP2O/6YkgjeB8HPIzPEUYFXOVmkLfOFXxlLm+wiK
 5v7RgZh7a9y8UhLMJYvuREemxJB/HSIvwTiWxHSsiBy/0fUwBelG1StfBIU/Hn8xluKh
 qjFl4sCDpPEJ8vE0ERFt4EXsvMBnXgJsLrqmb+RvSpVhsS7GRiAThtaOO6l0wYUFRNeq
 mrX7IGEPty9jnt1tm76Xlg8VTiwrChMqCvVFZ+ggE8pqEi0zbATTgvizqm7T9JbxheaE
 Z8lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797091822; x=1797696622;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yFajUYY+ltGzIaq5VL6WrLXuGy8nLsHowwvxBw2ibD0=;
 b=Hm8RhKWhEC0235ilgH2crWu2dOGIKhLVE/xB2DiEi3NE/qBC/aaq3O4Se67mu3q+9m
 CGIfhbbLlMOrAQ3qemKT/a6R0HPMPWKkKVXArymg6rvzTr9az/Jgtwi617utvDypu53g
 DHOet6E2RdNfLmyrNyMWf+q8+juRd7FzDSHqIjV3K27bXWLLHfwiRYj6xyhiie3huNty
 whT9gAAX/3sSqXmDre526kkrHh6Lxmilj3q74JQgI0vM3DHRKSljMxsf5v5/6xANnH/m
 J0xNh2513DsEtRteXxQridV+JqN1WMVfNUsFSRwkhrN60ll1wGxkF0u7TJDHaF6D4Jka
 TjQQ==
X-Gm-Message-State: AB4q+uG0oJodqhCsMLRHzG29w/jK+WQajpuedf10WhvxyqxIOFGcVfHp
 7iD6uPwBN5J/jWjdNciZ7tPaMObNYq1RKEScb+cGWspIF9ueqNVZq+MVgMl/zPQ+QpalaB35f2v
 aC3QUFr2al2OpCJizVPcWAUqCSfgj+tEB+e39fu8TBqDjiX0WR9FHumyLyFNzGNE74Q==
X-Gm-Gg: AZFdTZcanymGSzpUNygwN8jpo+Uyn8cRvFnn58GXgysm2qywExBG7jbSalhdtOEjWxV
 XgdEibFSlm+z/geDF1/NSzPR52dJhtFq55I3z4vkcXUnmlZiQ/fFZfSs1jCGfguWnNsUx9TUZ2l
 owCOexafoSDw+EHEUjQ1d7EGgJDmca+o1l+j6HVEAppZGOckV/D6+swtwiXtdCseX0HGjG2ZNiI
 A1oq29Lr/qI7fg9/Njitz/TQxQJokywtQEzEKiMB4Fhbn5Z2Hr4TvJ1SYwij2Tg199SgLJ2pVMa
 vEwutML3AXoLucN9S5MRUtDHUKngcJxEMm8Qq/bfFdg2cOKHYcvKx/aFux+qiRR/KBj/jKZrxNw
 SH3ftB1yVVgBGcGg1MDSDdtcLSVRvCcrOae4f8LVVnSzMsGRy6/wcsAyqITYhYpl3xyNBq7VT7y
 V8jPSANFJUvcG3kS9p8vqj
X-Received: by 2002:a05:7301:1691:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-389f623a442mr2253336eec.3.1797091822171; 
 Sat, 12 Dec 2026 08:10:22 -0800 (PST)
X-Received: by 2002:a05:7301:1691:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-389f623a442mr2253327eec.3.1797091821626; 
 Sat, 12 Dec 2026 08:10:21 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770bd70sm8210730eec.24.2026.12.12.08.10.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 08:10:20 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 09/10] docs/system/hexagon: document PMU and
 limitations
Date: Sat, 12 Dec 2026 08:09:51 -0800
Message-Id: <20261212160952.1363423-10-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfXw/lPMzb+jnFU
 72qNPCVPeS/s0VkPvZVhyIfeaTAsEO3U9TycokehfClm4gRfQgjjxpTAOyab2sLFCUfAl25rkY/
 yR8NydGrTxGE8rjXFjOhjux2EaWEJ/fHRzN7y132aWA/beyKSC4WkUn9ps0kllqsUNZor1JipsY
 A3lIh5lC2HVLd3doPrhUyaiVbgy2zoDm0U8BioN84UihWy7juMW01MkOCHECnZ3qxsFgTgUz4+H
 mNWvzX+keV3er4wfz0bfDk1z2beskz4WZleoGA5QbWAXM8seBFZgToQLLKye8EKxH6M38ubg/u8
 ovv1vwsTkrBrXY6TCkBOKuppbg7IViKnrlDHQNorpzg5FZy5SN1fgGG9HPvE5z2DOEIxT1PXuaf
 AW1dhn4RrMvQl/kYCMxOPJ4paVblHGs2tAiOm68YryEyeP2kOkSliohCJp1X7y+xe5h9RTd8qYo
 UQXhJO4556LIq0imqfw==
X-Proofpoint-ORIG-GUID: DZYUNt-Wf7mEC2W-touqCvLBr8TbgGbX
X-Proofpoint-GUID: DZYUNt-Wf7mEC2W-touqCvLBr8TbgGbX
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d71ef cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=J0RjullpXTW1Yh16hb0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX9n6Ta3INzCUf
 pDaesWEbsFNZVeSsEs72Fgg/dW3bMK2ezE44DnVJ66V6yxOG3vuoTxl3KAJ8tcYoYL37IAH8/RN
 ecaJD0Svdo0pyg4SHzbCJNDlyGPs/js=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120064
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVzY3JpYmUgdGhlIFBNVSByZWdpc3RlcnMsIHdoaWNoIGtpbmRzIG9mIGV2ZW50cyBhcmUgY291
bnRlZCwgYW5kIHRoZQptYWluIGxpbWl0YXRpb25zIG9mIGNvdW50aW5nIGZyb20gYSBmdW5jdGlv
bmFsIGVtdWxhdG9yLgoKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJv
dXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4u
Y2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIGRvY3Mvc3lzdGVtL2hleGFnb24vZW11bGF0aW9u
LnJzdCB8IDM0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCAzNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9lbXVs
YXRpb24ucnN0IGIvZG9jcy9zeXN0ZW0vaGV4YWdvbi9lbXVsYXRpb24ucnN0CmluZGV4IDQxYTlh
ODQ2N2Y5Li5iMjY0OWUxNjY3OCAxMDA2NDQKLS0tIGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9lbXVs
YXRpb24ucnN0CisrKyBiL2RvY3Mvc3lzdGVtL2hleGFnb24vZW11bGF0aW9uLnJzdApAQCAtMzMs
MyArMzMsMzcgQEAgSFZYIHVzZXMgMTI4LWJ5dGUgdmVjdG9yczsgNjQtYnl0ZSBtb2RlIGlzIG5v
dCBpbXBsZW1lbnRlZC4KIFNlZSA6ZG9jOmAuLi8uLi9kZXZlbC9oZXhhZ29uLXN5c2AgYW5kCiA6
ZG9jOmAuLi8uLi9kZXZlbC9oZXhhZ29uLWwydmljYCBmb3Igc3lzdGVtLXJlZ2lzdGVyLCBUTEIs
IGFuZCBpbnRlcnJ1cHQKIGRldGFpbHMgcmVsZXZhbnQgdG8gT1MgYW5kIGZpcm13YXJlIGF1dGhv
cnMuCisKK1BlcmZvcm1hbmNlIE1vbml0b3JpbmcgVW5pdCAoUE1VKQorLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLQorCitFdmVyeSBIZXhhZ29uIHN5c3RlbSBtYWNoaW5lIGhhcyBh
IFBNVSB3aXRoIDEyIGV2ZW50IGNvdW50ZXJzIChgYFBNVUNOVDBgYAordG8gYGBQTVVDTlQxMWBg
KSwgc2VsZWN0ZWQgdGhyb3VnaCBgYFBNVUVWVENGR2BgLCBgYFBNVUVWVENGRzFgYCwKK2BgUE1V
RVZUQ0ZHMmBgIGFuZCBgYFBNVUNGR2BgLiBUaGUgYGBHUE1VQ05UYGAgYW5kIGBgVVBNVUNOVGBg
IGFsaWFzZXMgYXJlCityZWFkYWJsZSB3aGVuIGBgU1NSLlBFYGAgaXMgc2V0LiBDb3VudGluZyBp
cyBlbmFibGVkIGJ5IGBgU1lTQ0ZHLlBNYGA7IHdoaWxlCitpdCBpcyBjbGVhciwgbm8gY291bnRp
bmcgY29kZSBpcyBnZW5lcmF0ZWQsIHNvIGFuIGlkbGUgUE1VIGNvc3RzIG5vdGhpbmcuCisKK09u
bHkgZXZlbnRzIHRoYXQgZm9sbG93IGZyb20gZGVjb2RpbmcgYW5kIGNvbW1pdHRpbmcgcGFja2V0
cyBhcmUgY291bnRlZDoKKworLSBjb21taXR0ZWQgcGFja2V0cywgaW4gdG90YWwgYW5kIHBlciBo
dyB0aHJlYWQKKy0gc2NhbGFyIGxvYWRzLCBzdG9yZXMgYW5kIG1lbW9wcworLSBIVlggcGFja2V0
cyBhbmQgdGhlIEhWWCBBTFUsIG11bHRpcGx5LCBzaGlmdCBhbmQgcGVybXV0ZSBpbnN0cnVjdGlv
bnMKKy0gSExYIHBhY2tldHMsIGxvYWRzLCBzdG9yZXMgYW5kIHRoZSBITFggZXhlY3V0aW9uIHNs
b3RzCisKK1doZW4gZ3Vlc3RzIHNlbGVjdCBvdGhlciBldmVudHMgdGhlIGNvdW50ZXIgZG9lcyBu
b3QgYWR2YW5jZS4KKworTGltaXRhdGlvbnMKK15eXl5eXl5eXl5eCisKKy0gVGhlIGhhcmR3YXJl
IHRocmVhZHMgb2YgYSBtYWNoaW5lIHNoYXJlIG9uZSBiYW5rIG9mIGNvdW50ZXJzLiBFdmVudHMg
dGhhdAorICBoYXZlIG5vIHBlci10aHJlYWQgdmFyaWFudCBhcmUgc3VtbWVkIGFjcm9zcyBhbGwg
dGhyZWFkcy4KKy0gYGBQTVVDRkdgYCB0aHJlYWQgbW9kZSBhbmQgYGBQTVVTVElEYGAgZmlsdGVy
aW5nIGFyZSBzdG9yZWQgYW5kIHJlYWQgYmFjaworICBidXQgbm90IGFjdGVkIG9uLgorCitGb3Ig
dGhlIGZ1bGwgZXZlbnQgbGlzdCBhbmQgcmVnaXN0ZXIgbGF5b3V0LCByZWZlciB0byB0aGUKK2BI
ZXhhZ29uIFY4NSBQTVUgRXZlbnRzIHJlZmVyZW5jZQorPGh0dHBzOi8vZG9jcy5xdWFsY29tbS5j
b20vZG9jLzgwLU4yMDQwLTYwL3RvcGljL3BtdS1ldmVudHMuaHRtbD5gXywgdGhlCitgSGV4YWdv
biBWODUgSFZYIFBNVSBFdmVudHMgcmVmZXJlbmNlCis8aHR0cHM6Ly9kb2NzLnF1YWxjb21tLmNv
bS9kb2MvODAtTjIwNDAtNjEvdG9waWMvaHZ4LXBtdS1ldmVudHMuaHRtbD5gXyBhbmQsCitmb3Ig
dGhlIEhMWCBldmVudHMsIHRoZSBgSExYIHJlZmVyZW5jZSBtYW51YWwKKzxodHRwczovL2RvY3Mu
cXVhbGNvbW0uY29tL2RvYy84MC1OMzA0MC0yMy90b3BpYy9obHguaHRtbD5gXy4KLS0gCjIuMzQu
MQoK

