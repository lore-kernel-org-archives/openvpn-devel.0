Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30104606A680
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nBLb8yxZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hZ1u3uF4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cbCCsUVz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eR3UMpmo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AsCKI3ZRxrBX2F+SI/KSTo53ODU8rg/+zJtuzm0vWuc=; b=nBLb8yxZG/9e/U84DDtzbICbME
	ZsnQ2Gv8VivmS+Ng6hMqF0ZXFwWlqDaS5Y6hbAhmhhQrCXa2GqNxPM0rHlgdy+Lvr0abp/LZ5enPr
	OR4uEKPZaxbwJQXzyN04BPy+k+BA+oosWmFMXxEuju9O2NkKRKbMV7BxqITq2ynmqT8c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVty-000000003N0-1f5g;
	Fri, 18 Dec 2026 11:13:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeVtv-000000003Mr-1gQs
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:13:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JDiQuaMq+33qmviv5027I2ZbG5CDtqC3CakWbTWPWcg=; b=hZ1u3uF4dTaIsD5C4uGvKrBJfq
 NmIKEBX4940c86GnjKKjKLAR+hNq8Mjxgq0RjqnKIsUQetENyQBrIsb3ieEpySGhuPEyivBuTk0zP
 P/yNfKeL2KNpLNc0NdzW2AbSPsjae8TybqweuiMtOyM7oAkVZSTTeun7D+P2NNSfZ70o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JDiQuaMq+33qmviv5027I2ZbG5CDtqC3CakWbTWPWcg=; b=cbCCsUVz4k0pTS2NM+4J/Hf6wr
 eyvYlc1ZUircxGeUyHa1a6jBi5+CAL6Hdjkw6BBOok0F8dapjP+95GratObHqLVGmispS7E6Mxu4C
 OBOQFO51R5T9GuUNypzcmwKAg56Uxr+A+EyZdIH+i5tNRNQHqmW/pr1Fr4i1FV5yXhrg=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeVtr-000000003vz-0oI8 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:13:27 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1264718f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 03:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797592396; x=1798197196; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JDiQuaMq+33qmviv5027I2ZbG5CDtqC3CakWbTWPWcg=;
 b=eR3UMpmoPsRCGBSvlNO8frL311IbW5lwNcraQ6VWurbuPhi1Jd/ekMqQwHhoj8wu/g
 MMEJ+jhlJeqiHW0BTELMZnOTlP21nWLUej010fuROkh8p38xj+5hE2rnNP+DZoJ6Dc2e
 2PTswi4o/Z21m6r2IaqfZ2GVkEmg4iO4wn/O9JRhYJHY6Ebr0G5TnQ5aZn224sY2zaEG
 cRj2mmMgdNsOM2MbksdJ/6RYiDim/1HXLrgpsHIAgTHUfKcVv0M3ua7CNR2ZrkvSWZ1c
 Dov6gs+Ff8z105y14OiLKTDH07D54+EDHJRFbr77+rS3Y0gn4G5zxeWxWg80w8nSI/vQ
 PbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592396; x=1798197196;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JDiQuaMq+33qmviv5027I2ZbG5CDtqC3CakWbTWPWcg=;
 b=071TXRHV6hb/cV8kA4Jk/BaLm53PDaSJxhFaI99znWmOXZzp3o1RemkqSmVdlH2SMp
 GbM6HDu5ndh4fyEmC2BnJN0RycKCJ1sJJFHfWtpfsFE25v+xDbl5qJ8GXmkTADVIgedD
 Ojm0B/DFufimCk21Q7HTxbSSCTgAWa72H/rZNRsaT1i+u721njg6y7eaeq+VVkLxvtKx
 IxFUuGq5q91dLzYQlar3D2XpZyJfuCqThF0FnRe897txF0kfOL7p9BEoMwPiuBQYHwxk
 j8+Ykf5JbK7bg8RXElWtLGYyqoWNh88dlrNMvcekYmhU6Pm4srouF+pqYscyPjQZP66l
 F6cw==
X-Forwarded-Encrypted: i=1;
 AL+hErGDL2WIQ4kXY5/Al/EE2kbvQ7MKIfIkVKJTelAujRlFjY9q4DB+hBepPaIgy5I5thTYSguovItTyeUn2GYP@lists.sourceforge.net
X-Gm-Message-State: AB4q+uETA4qIirgzekT9KD+BodNl23ixI/dTJHOe2/Z7gTPvZzw7vam3
 JIkhl0VEhx14tO0j/Y/+u8Te0aF2PMxcrpWtAmWENjDH/oIPEw1ADqm3xydrtLaYoed3jCIvljd
 VwR5oBM6LJ42qHc3mTAXOIs0kM8QyGpqbL5vTSlubmn4Bkc0yYSloFLHl1Jgw6q4uwG/M
X-Gm-Gg: AZFdTZdjm7ScZdc6yq/Fzxp5osdNZ01nHy6u0HRuaLLgCH7tkhELCFDmYHO51l050Qx
 p+NjZQmwqGdfcp5bUbSfPuJzm18jcmKjgmIKEKvUJ1+4VC2KTJ4bFJWAZ+BzVMFxz2rbp80uUs8
 9PkvquqPky7OeULGyg6ZvrdQ/7IquTJ2hhpuTQFGU31c+3YAz3/LEhcwSlYgfR2YcYhtI/z3zOe
 BajCmqKdz9NPLoHAUIadkFVBKRqN83D2FbY2TIYnzXBBCm94qppNCz/OiIuf0/vNJzkQtXz/v6N
 Zf//XZ1yiLI1Bs0YKAgzZeC5bzaRluV+szS5aIi5uHMrHRtGcFiT4kMoI8QssAw7fw6aAxFyEAQ
 s85EMcIcQnI+S/pD/R7az8tuPd8WoaRw9E5Duj3lZ0rl5AyYOAvk4fYnPUjFrzMQTG1Cnf2Nikt
 h8FmX7xDfCRMVKzmUSoYocTLushUgxjE4alm/7+8sMfbURxxXfsa+eWOUyz3IamhgpftxDwg4Ah
 u01S+6/b7GAUqge+9K3vuHbfoz4OT36uOAvCD0Co/Qwgq8K1IX1koZRvD5oMjAi7hPcIknPO58t
 6450YxoESAARMvy7/Iyvq7ZVPB9dONX/HF7USxCJM8AA+Kgrk1JeqdfGVRMMPmZiKfEQl4sYGpk
 FGsDKkUxGQ4ZXa7i1soMBmeGrNH/5DB4S+Huol6B6zshupJcpV9rcL8+tF3TBrX35mmhG9aCzam
 zJHLeJeyVAHMV1GXmHp5sbgmo=
X-Received: by 2002:a05:6000:29c2:b0:4eb:65e7:b4d7 with SMTP id
 ffacd0b85a97d-4ec1a883e3amr6395325f8f.2.1797592396233; 
 Fri, 18 Dec 2026 03:13:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ab0csm20183755f8f.7.2026.12.18.03.13.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:13:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 11:13:14 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
X-Gerrit-Change-Number: 2423
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2423?usp=email>
X-Gerrit-Commit: cf333664841caeff02de4c241691c4913ce57d48
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 11:13:14 +0000
In-Reply-To: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
References: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkllZjQ5MTAzZGFmMjc5ZjgxODEyYmU3Y2JiOWVmMWY4OGRiODQ1N2QyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f14278c65c6e165986ef854e2445cda814c12fd2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeVtr-000000003vz-0oI8
Subject: [Openvpn-devel] [M] Change in openvpn[master]: plugin: Document
 actual syntax for --plugin and cleanup related code
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6319877222872357394=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6319877222872357394==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="F16Bg9vCtQg="; charset=UTF-8

--F16Bg9vCtQg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail )

Change=
 subject: plugin: Document actual syntax for --plugin and cleanup related c=
ode
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 3: Code-Review-1

(3 comments)

File src/openvpn/misc=2Eh:

https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2423/comment/91eb8edc_5d92b1d7?usp=3Demail =
:
PS3, Line 49:     @return array allocated in @p gc
Nit: I don't know if w=
e care, but the other comments in the file use a single `*` on each line pa=
st the initial `/**`=2E


File src/openvpn/misc=2Ec:

https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2423/comment/99f32f01_27bf3914?usp=3Demail :
PS3, Lin=
e 573:     if (first)
`make_arg_array()` is only called with `argc =3D=3D 2=
` now, so `first` and `parms` are never `NULL`=2E


https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2423/comment/3aa65576_5ea5e4e9?usp=3Demail :
PS3, Line =
694:         const int c =3D *line;
This now breaks the `isalnum()`/`isprin=
t()` calls=2E

Maybe `const unsigned char c =3D (unsigned char)*line;`?



=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief49103daf279f8181=
2be7cbb9ef1f88db8457d2
Gerrit-Change-Number: 2423
Gerrit-PatchSet: 3
Gerrit=
-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Commen=
t-Date: Fri, 18 Dec 2026 11:13:14 +0000
Gerrit-HasComments: Yes
Gerrit-Has-=
Labels: Yes

--F16Bg9vCtQg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail=
">View Change</a></p><p>3 comments:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/misc=2Eh:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2423/comment/91eb8edc_5d92b1d7?usp=3Demail">P=
atch Set #3, Line 49:</a> <code style=3D"font-family:monospace,monospace"> =
   @return array allocated in @p gc</code></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Nit: I don&#39;t know if we =
care, but the other comments in the file use a single `*` on each line past=
 the initial `/**`=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;=
"><p>File src/openvpn/misc=2Ec:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom=
: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423/comment/=
99f32f01_27bf3914?usp=3Demail">Patch Set #3, Line 573:</a> <code style=3D"f=
ont-family:monospace,monospace">    if (first)</code></p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">`make_arg_array()=
` is only called with `argc =3D=3D 2` now, so `first` and `parms` are never=
 `NULL`=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2423/comment/3aa65576_5ea5e4e9?usp=3Demail">Patch Set #3, Line 694:</a>=
 <code style=3D"font-family:monospace,monospace">        const int c =3D *l=
ine;</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">This now breaks the `isalnum()`/`isprint()` calls=2E</p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Ma=
ybe `const unsigned char c =3D (unsigned char)*line;`?</p></li></ul></li></=
ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2423?usp=3Demail">change 2423</a>=2E To unsubscribe, or for help writing ma=
il filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Em=
ailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2E=
org/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2423?usp=3Demail"/><meta itemprop=3D"name" content=3D"View C=
hange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comm=
ent </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2423 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> G=
errit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 11:13:14 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--F16Bg9vCtQg=--


--===============6319877222872357394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6319877222872357394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6319877222872357394==--

