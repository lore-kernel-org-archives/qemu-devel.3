Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8122C606A332
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f5uFAkGk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KfMPS0xl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTrM-0008DS-2B; Tue, 01 Dec 2026 14:49:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYTqR-0007vj-CR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:48:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYTqN-00080N-9t
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:48:52 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1Jd2Xd2728130
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 19:48:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=rycrC9d4QsHkMNXRjbqMMR
 d2+WWwp0IdSv+OzahNoEU=; b=f5uFAkGkLVM8OqIoBMh/83rvUNNQ2O3kvIlcPH
 VIq/jIRrsTKlaQAmNcpjKzIEDgQgg4wwaLjUBLdNt4NdgaYtzHTIKs3c/jIl5kNk
 1dMMdQiOzjfY3vdrf1VPgtEMQ1ccld91HDU6fe869zk7IPFn6JAXPQi/BM5oj/MP
 lWCs0FAgCmTtes2bLaEelItoGFDMPgpzkuxYvNk6db0Ya2bz/focgU7K0JIvDriI
 dXYWpv9lgcOFHFsZ1S9PKFotBdysd61OuGc/SUJdqxw/g4cxdcBWVG+rr3cQPc4k
 GAfyobpzY7zQEN5rMxH33MyhBQNgClDIM24kT0ZNposenUMg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0817m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 19:48:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso14149262eec.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 11:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796154522; x=1796759322; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rycrC9d4QsHkMNXRjbqMMRd2+WWwp0IdSv+OzahNoEU=;
 b=KfMPS0xlCjBC8dqGFa0vSiIKeAYuu+VKZYAODmahnrMy5lujEtAVz5dxGyUUjfqAFV
 KL3G5oSRCAp00lP7IMpC0a8E2Ggzsen2mg75UAlUpvdYIy3O/g66hk8/p9rc9pW87s3F
 /hrjKa5NzT2E25jhdoeSJUNiAxkr8S7mUmrLIyqksIaZa0WGX/Nod4QRCEFNHhl7DsF3
 ZvVS9Y5SRvuj6ZBcYyCKancpcaO4CxKh3Ku9HmkZrdj530zo61rBpKV1UmNaF4iQ6MPw
 VJJFBtWnKbmUzA0lM75Gj5LqAswqkkqFqo2KQkSIoy7GNnTZIsWy8opOosxvXimZi1FD
 7jOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796154522; x=1796759322;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rycrC9d4QsHkMNXRjbqMMRd2+WWwp0IdSv+OzahNoEU=;
 b=qPQfRY8/WzXR7Zv5vAGRa0oOuquqebRLFf67+fl8Z1GVcJmkYU+ZQD7ozdUwk2HsEB
 jGgqjVKQxsNAkm21mxxYB8L7e66VRhyb9LlTqz7WPMrspoMTVOmD9EMg7jNV72OmtCMO
 /iqHZTiwxhTFrBO3w1MlKPj+C7g2OJFL8dfqJgDhCL3gLGsL6aEm7ZmPjkzIF9O3wmbf
 wNTdcglLBRgP3NYlABp0F6x/zGYqbA5pVzDPeqULoVcdYPbNR1LYWzzvSE6FTWeF2xBW
 1VChG0Ig3ouiMxvukiWFkX37JlbdEPvJK+NeY0enM72FhGbelxAc0sELr8KnjsEbdJJc
 3wxg==
X-Gm-Message-State: APuU4Z+C5qrsBZ5fE+eX7LYqp5m6AeAN7nK/5HJ70zymzaknN1HfSteU
 fVgs6v2wnSu3FEviFnS6uw9DlTYifpoQrXbyGe+wK20uVYk4aU717hVBsF7YuuBUHRLggfc/fDd
 sceL7u7+tsTAOj6ptzUNCZh4w6S8euBJijgYbiVRXS5xlOstEEH2sL4bDyuK2alU6qw==
X-Gm-Gg: AZFdTZe/6ygg2tAWZkphhEGO27RUxU2ujDyu7Klu0CJExwMJH5cKOUu9X1Jpp4XLWWh
 4OuZPzNU6iB/WIviUaK/88B1p2HJ50LQjbHHVgjGttcyyqMktWjmzXFi53dg1jnzuxgJ49NFoM0
 24C+yVkg/x6kdklYT4/tVpKOAoU5SVuiI6N0882msBT3LDKGaArZORJzi8uICqEFDhUTKrhhL8+
 wz6Pq7VXmjsFI2GCvC4Oat6esvOnblmES7bIepHVImSXfDNAKa0ZvCRsmZ7rkmHp0y/5uSRCKrF
 3a5ZCj5F65Zlm2pPldcNWWwhYD2ir4ZEMg3dkMGpLJwyYXHZmB2zLXrHtwZUu4ORJyGCJoe1SgN
 5iY4X6voImdIKMo2GG5yWlmgOOSIrQyvc7aeEHaj+DSseaBeM0H9Op1vJbZrOXnHJznVkFEQ08I
 PDEwhGCdgVX/eDMqB+PfkWCA==
X-Received: by 2002:a05:7300:601e:b0:386:1e2e:ce0a with SMTP id
 5a478bee46e88-3861e2ed1bcmr38031056eec.27.1796154521687; 
 Tue, 01 Dec 2026 11:48:41 -0800 (PST)
X-Received: by 2002:a05:7300:601e:b0:386:1e2e:ce0a with SMTP id
 5a478bee46e88-3861e2ed1bcmr38031035eec.27.1796154521145; 
 Tue, 01 Dec 2026 11:48:41 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566fdce48sm118695864eec.14.2026.12.01.11.48.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:48:40 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 0/1] Hexagon: systests + linux boot test
Date: Tue,  1 Dec 2026 11:48:38 -0800
Message-Id: <20261201194839.2764301-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OCBTYWx0ZWRfX5sU1jXvesKTr
 bY36sMllOiQ7gWTaJq/KOeDEejAtiP3gdHUpLaLFb1XSJmt4YcNkY5zdQFiem6Zoy79Fu11J8p9
 ukFix/f8CzdY7TZ5ZE+BhgstVLxOjxJVXqPR4goa/nlXo4QLb+m7C0kxEG5VJJwqxbGlh4HrtTA
 HpFJc0sxJ2evGMDIq57iZqZxZNxXS4SzFrAaoJ7NW7l9MnMg+pQ6dMnTS2RYprSfVTX1CgpRzqp
 nEdNfoz+EN22i1bKbXZQ5GbeKuIdYzMS7VPD7q44uSCy5iAlF7A6J5q1Fsh8qpcTy2HPUZaLLgF
 0JmWyFUxszJ1rYAMiKhcUnmT8mNQHQiS49FogW7hCn2jeGCYL7LJw+nFL3xdndzy/15vXrUimhk
 vbMq4YO+emubP1nwN6aO3lsofPj48sXURILiYfHML+MATJfLIhZ6nt8owVKREobex8N1ot2RiGP
 CBW/R5qVlLkf6joVXZQ==
X-Proofpoint-GUID: vHd1b4n4Bjdj9dN_YFWjUSpiBNdzuU_z
X-Proofpoint-ORIG-GUID: vHd1b4n4Bjdj9dN_YFWjUSpiBNdzuU_z
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f249a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=iC-rpF8-RSoX5--s97EA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OCBTYWx0ZWRfX83sdd8MtCKXN
 KY6a+lJixmoPp4VkaGH+tXGKkUV0R8dP47J+Co7Q91l9aKeu1ZZKVq1QhCK0AW7Ocn2cOLLHLWR
 ZPVjgb8iDpxbvuJFU8O0fbCrv1jSZXk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010078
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGxhcmdlIHN1aXRlIG9mIHN5c3Rlc3RzIHByb3ZpZGVkIGluIHRoZSB0YXJiYWxsIGhhdmVu
J3QgYmVlbiBydW4sCndlcmUgd2FpdGluZyBmb3IgZml4ZXMgKyBmZWF0dXJlcyB0byBsYW5kLiAg
VGhvc2UgdmFyaW91cyBmaXhlcy9mZWF0dXJlcwpsYW5kZWQgdGhyb3VnaG91dCAxMS4yIGFuZCBu
b3cgd2UgY2FuIHJ1biB0aGUgb21pdHRlZCB0ZXN0cy4KCkFsc286IGEgbGludXggYm9vdCB0ZXN0
CgpCcmlhbiBDYWluICgxKToKICB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb246IHJ1biB0aGUgcmVz
dCBvZiB0aGUgdGVzdHMKCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vbWVzb24uYnVpbGQgICAg
ICAgIHwgICAyICsKIHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2FyY2hfdGVzdHMucHkg
fCAgOTYgKysrKysrKy0KIHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2xpbnV4LnB5ICAg
ICAgfCAgNjIgKysrKysKIHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X3N5c3Rlc3RzLnB5
ICAgfCAyNDAgKysrKysrKysrKysrKysrKysrKy0KIDQgZmlsZXMgY2hhbmdlZCwgMzk0IGluc2Vy
dGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA3NTUgdGVzdHMvZnVuY3Rp
b25hbC9oZXhhZ29uL3Rlc3RfbGludXgucHkKCi0tIAoyLjM0LjEKCg==

