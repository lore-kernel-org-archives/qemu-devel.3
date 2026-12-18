Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26E4606A68C
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NoLZQuc5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i0MUgPVj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXYc-0004Pr-19; Fri, 18 Dec 2026 07:59:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeXYa-0004PJ-Aw
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:59:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeXYY-0002Zm-4b
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:59:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797598769;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WT9k2+DX34aV0/+otXKXOjFBpLyQfcnNAzQiDBGJi80=;
 b=NoLZQuc5IUnduu0rsJwWjinBSvywsx8gZypnUs+/QpNPJrRZ+mnf9sTaayp1f9IQwG7hxu
 x3EBGTwGp+PmmE5qidaK00o0vHdcYcAeBNd5H/TKl5AQcEzaY5lSGA9jKk4PDV7GW0niNf
 GjtWGnj/XzN4gMHjzSmBdCt7bwE7P+U=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-yfRMRBJeP-CO5afbXSVlYA-1; Fri, 18 Dec 2026 12:59:26 +0000
X-MC-Unique: yfRMRBJeP-CO5afbXSVlYA-1
X-Mimecast-MFC-AGG-ID: yfRMRBJeP-CO5afbXSVlYA_1797598766
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4eb7984ed9bso1184725f8f.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 04:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797598765; x=1798203565; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WT9k2+DX34aV0/+otXKXOjFBpLyQfcnNAzQiDBGJi80=;
 b=i0MUgPVj971fHVS5nq3c4etzzm4z5ek/yx16SpllgOuZUl2yztY2ENXQo2vGih/7pj
 YdBiiTnxWF0FRN37GGnMLfUBxEYJcf1PgaH/e/ZMmmKHE75zRzaoz5yMmZqLAX00D1ev
 QY4bxk+LYd1Oh2IWlfvqIBs4YtmpJj+yCsKj6RSliPMqZQFnIp0MFmrFUo/V/iIsKrYm
 S5cUr9/Bdarg26dx3AooAC5CMpNXQBgEGdqgmhA6c6BxpXNeF3tjhKGvJSttV/J6vPy4
 bhMcS6EVxy6lAk+z2MuGi+lAPcdyO+33NMfxBIC0qDyleaAZN6K+6DBYLPG5jn+PMObH
 ezkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598765; x=1798203565;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WT9k2+DX34aV0/+otXKXOjFBpLyQfcnNAzQiDBGJi80=;
 b=Up9beVBASM3svK+lyjd+McRLazDUcz8+Fo4iDt0N9BrY8TdSZXKxlo1Qt5UR+N0Usq
 OYYM47kyj/Ove712bj3dGz4sB+ajDxv3Btg1cMbLnsDVy+8coZQvnntthHER9eHuMJRZ
 DCdW9ojkwzI56gECkhEB4hMpOt7b0Kexre13dn+dnACL+FpC+d5xxwwqhaVIm91MYC+k
 UnvUMD+VhCGufi9u20CxlGDh5TggKXFrerOgw18UFbDO2oOp8XmfTLU0my5gQrx9WPmE
 M0LOSudHfkaEnXVkY1cSWvJdsHx/dZj38GsHpn/m5oaKdGz0dQGlAV9p4BtVpuoHPT1n
 1AWw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhATzzZIoEDEeFYYQ6v/MG5uBf1GD9iWudA6VeU1d0r7fq88Buupvxnpd625ZG1EnIiqCIOBAaNbvJ@nongnu.org
X-Gm-Message-State: AB4q+uFe3ljMbXkR15TEgD/0PuevklBwXuBDMZuc7NA6lzPCILJrYIvF
 ystHsM0Dlk7ZXWs9oowCOySYpnVq4ghruwtsGxBOwQBEXHaayM4ndrwihA+aIUeulGjMftGMnXc
 Km6BJFDDdHx5hkQNmKroIqilM5Vm6vAwEk74ttTqbHQVV1oN/nPPtnoEf
X-Gm-Gg: AZFdTZfHnZIbLzGYAPoZRUpYC9ZLOa5eV7glNX3ULSz2svzKko7GIUMVzpCjp9KGwLk
 MHmWWFRqXGRTug/fak8Nf57wCjHKQmEaUs792WHygrgULN7F0EVjkCAXnVJ95O9Ujvg/DdSxH92
 9SWiFsyTdG/w0sjDOU3pf30qWhKYT5XXl4U1JPe73GRnH86GuuqOgpqMbld07+ve1QNz/HehLxq
 DLLvP1mv6h8pU124Ql9eEYfPYxrK2ORHhsQiZ/sdmyzu+z+FawENaF2BNkJ5LQS/XS6gYDpKj8W
 9NjdclBPzF2A6GNgXJ5ZgzSbRZrKuCIgr9u18KGlNln356Bj5WFUSsYBcUFu3TG+EfiqRagx5fo
 KO0bZX/omhFW/YsBg4rYH1Isysn9q7cUFp7HiaGM2iljsLRS8YqcyQ+Hp0Iv/5Tanoy/KivSg2T
 RSjyYWGseWqiG4sDoloMQCGuf/cpm8TN+Gk7e9FuaHb++ncPdApHSZzfT+HsufyoEYYosRw5ymY
 fr8bal/4mMWgP2t
X-Received: by 2002:a05:6000:420d:b0:4a9:dcdb:2e23 with SMTP id
 ffacd0b85a97d-4ec1edd0482mr10203157f8f.56.1797598765641; 
 Fri, 18 Dec 2026 04:59:25 -0800 (PST)
X-Received: by 2002:a05:6000:420d:b0:4a9:dcdb:2e23 with SMTP id
 ffacd0b85a97d-4ec1edd0482mr10203108f8f.56.1797598765225; 
 Fri, 18 Dec 2026 04:59:25 -0800 (PST)
Received: from ?IPV6:2a01:cb08:8f1f:9e00:76db:c6cf:fbca:42fb?
 (2a01cb088f1f9e0076dbc6cffbca42fb.ipv6.abo.wanadoo.fr.
 [2a01:cb08:8f1f:9e00:76db:c6cf:fbca:42fb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec9c60c76asm9050117f8f.6.2026.12.18.04.59.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 04:59:24 -0800 (PST)
Message-ID: <5df57b5e-773a-47ab-91f0-8cd5ddd1178a@redhat.com>
Date: Fri, 18 Dec 2026 13:59:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] MAINTAINERS: add pseries hotplug and caps
 functional tests
To: Aniket Sahu <asahu1x@linux.ibm.com>,
 Anushree Mathur <anushree.mathur@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Amit Machhiwal <amachhiw@linux.ibm.com>,
 Miles Glenn <milesg@linux.ibm.com>, Aditya Gupta <adityag@linux.ibm.com>,
 misanjum@linux.ibm.com, Chinmay Rath <rathc@linux.ibm.com>,
 Utkarsh Verma <uverma@linux.ibm.com>
References: <20261124110030.30097-1-anushree.mathur@linux.ibm.com>
 <20261124110030.30097-5-anushree.mathur@linux.ibm.com>
 <4cc49250-d66a-4e8b-9597-873f090e300c@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <4cc49250-d66a-4e8b-9597-873f090e300c@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 13:53, Aniket Sahu wrote:
> 
> On 24/11/26 4:30 PM, Anushree Mathur wrote:
>> Add entries for the three new pseries functional tests introduced in
>> the preceding commits:
>>    - tests/functional/ppc64/test_hotplug_blk.py
>>    - tests/functional/ppc64/test_hotplug_cpu.py
>>    - tests/functional/ppc64/test_pseries_caps.py
>>
>> All of them belong under the sPAPR (pseries) section.
>>
>> Signed-off-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
>> ---
>> v3: no changes.
>>
>>   MAINTAINERS | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 15942aaba3..8456c5fbec 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -1705,6 +1705,9 @@ F: tests/qtest/libqos/rtas*
>>   F: tests/functional/ppc64/test_pseries.py
>>   F: tests/functional/ppc64/test_hv.py
>>   F: tests/functional/ppc64/test_tuxrun.py
>> +F: tests/functional/ppc64/test_hotplug_blk.py
>> +F: tests/functional/ppc64/test_hotplug_cpu.py
>> +F: tests/functional/ppc64/test_pseries_caps.py


Could you please introduce new files with a common prefix  :

   tests/functional/ppc64/test_pseries_*

and adjust MAINTAINERS accordingly.

Rename :

   tests/functional/ppc64/test_fadump.py
   tests/functional/ppc64/test_hv.py              ?
   tests/functional/ppc64/test_migration.py
   tests/functional/ppc64/test_pseries.py
   tests/functional/ppc64/test_replay.py
   tests/functional/ppc64/test_reverse_debug.py
   tests/functional/ppc64/test_tuxrun.py

while at it.

Thanks,

C.


  
>>   PowerNV (Non-Virtualized)
>>   M: Nicholas Piggin <npiggin@gmail.com>
> Reviewed-by: Aniket Sahu <asahu1x@linux.ibm.com>


